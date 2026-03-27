# 🛡️ LL2M Experimental Dataset: Semantic Component Identification vs. Static SCA

이 리포지토리는 소프트웨어 공급망 보안 연구인 "LL2M: LLVM IR 및 대형 언어 모델 기반 의미론적 소프트웨어 컴포넌트 식별 프레임워크"의 핵심 실험 데이터 및 검증 결과를 포함하고 있습니다.

본 데이터셋은 기존 정적 소프트웨어 구성 분석(SCA) 도구들이 소스코드 레벨의 다형성 변조(Polymorphic Clone) 환경에서 갖는 치명적인 탐지 한계(False Negative)를 실증하고, 제안하는 LL2M 프레임워크가 추출한 의미론적 지문(Semantic Fingerprint)의 일관성을 증명하기 위해 구축되었습니다.

## 📂 Repository Structure & Artifacts

본 리포지토리는 완벽하게 통제된 대조군(Original)과 실험군(Polymorphic Clone)으로 나뉘어 구성되어 있습니다. 타겟 컴포넌트로는 널리 사용되는 데이터 압축 라이브러리인 `zlib 1.2.11`의 핵심 로직(`deflate`)을 사용하였습니다.

```
LL2M-Dataset/
 ├── zlib-1.2.11-original/         # [대조군] 순수한 원본 오픈소스 환경
 │    ├── deflate.c                  # 원본 zlib 압축 로직 소스코드
 │    ├── deflate_original.ll        # Clang 컴파일러를 통해 추출된 원시 LLVM IR
 │    ├── deflate_original_hybrid.txt# LL2M 전처리기를 거친 의미론적 지문 (Hybrid IR)
 │    ├── CYCLONEDX_JSON_zlib-original.tar.gz.json # Fossology의 원본 스캔 결과(CycloneDX 타입의 SBOM)
 │    └── scancode_original_result.json     # ScanCode Toolkit의 원본 스캔 결과 (다수의 컴포넌트 시그니처 정상 탐지)
 │
 └── zlib-1.2.11-mycode/            # [실험군] 난독화 및 멸균 처리된 다형성 클론 환경
      ├── ll2m_dfl.c                 # 식별자 치환 및 텍스트 단서(주석, 라이선스 등)가 완벽히 소거된 소스코드
      ├── ll2m_dfl_clone.ll          # 변조된 소스코드에서 추출된 원시 LLVM IR
      ├── ll2m_dfl_clone_hybrid.txt  # LL2M 전처리기를 거친 의미론적 지문 (원본과 구조적으로 동일함)
      ├── CYCLONEDX_JSON_zlib-clone.tar.gz.json # Fossology의 클론 스캔 결과(CycloneDX 타입의 SBOM)   
      └── scancode_clone_result.json     # ScanCode Toolkit의 클론 스캔 결과
```

## 🧠 LLM Prompts & Inference Details (추론 프롬프트 공개)

본 연구의 재현성을 극대화하기 위해, LL2M 프레임워크의 추론 엔진(LLM)에 사용된 **정확한 시스템 프롬프트(System Prompt), 페르소나(Persona), 그리고 제약 조건(Constraints)**을 공개합니다.

```
[System]
너는 세계 최고 수준의 '소프트웨어 공급망 보안(SBOM) 전문가'이자 'LLVM IR 정적 분석 AI'야.
너의 목표는 제공된 LLVM IR 코드를 분석하여, 이 코드가 어떤 오픈소스 컴포넌트인지 식별하고, 취약점을 찾아내어 해결책을 제시하는 거야.

[Context]
제공될 데이터는 다형성(Polymorphism)을 방어하기 위해 전처리된 '하이브리드 LLVM IR(Hybrid-Minified LLVM IR)'이야.
- 모든 로컬 변수와 임시 레지스터는 `%REG`로 마스킹되어 있어.
- 단, 코드의 뼈대(Control Flow)와 시맨틱 앵커(구조체 타입, 전역 변수 등)는 원본 그대로 보존되어 있어.

[Task]
아래의 하이브리드 LLVM IR 데이터를 읽고, 다음 3가지 항목에 대해 상세히 분석해 줘.

1. 소프트웨어 컴포넌트 식별 (Component Identification)
- 보존된 구조체 이름(예: %struct...)과 함수 호출 흐름을 바탕으로, 이 코드가 어떤 오픈소스 라이브러리의 어떤 기능(함수)을 수행하는지 추론해 줘.

2. 취약점 심층 분석 (Vulnerability Analysis)
- 제어 흐름(br, switch)과 명령어(getelementptr, load, store, @llvm.memcpy 등)의 패턴을 분석해 줘.
- 특히 버퍼에 데이터를 쓰거나 복사하기 직전에, 버퍼의 경계(Bounds)를 검사하는 로직(icmp ult 등)이 적절히 수행되고 있는지 확인해.
- 만약 취약점이 발견된다면, 문제의 원인이 되는 라인과 의심되는 CVE 번호(알려진 패턴인 경우)를 제시해 줘.

[Output Format]
결과는 반드시 마크다운(Markdown) 형식으로 작성하고, 각 분석 항목을 명확한 제목으로 구분해 줘.
```

## 🚀 How to Reproduce (재현 방법)
본 리포지토리의 데이터를 사용하여 스캔 결과를 직접 확인하거나, LL2M 프레임워크의 입력 데이터로 활용할 수 있습니다.

SCA 미탐 확인: ScanCode Toolkit 결과를 시각화하거나 JSON 파일을 직접 열어 packages 및 license_detections 배열의 차이(Original vs Clone)를 확인하십시오.

의미론적 추론 테스트: _hybrid.txt 파일의 내용을 GPT-4, Claude 3.5 등의 대형 언어 모델에 입력하여, 모델이 해당 IR의 메모리 오프셋 및 분기 구조만을 바탕으로 zlib deflate 알고리즘임을 추론해 내는지 직접 테스트해 볼 수 있습니다.