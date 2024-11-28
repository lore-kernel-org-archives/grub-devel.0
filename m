Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2759BD6D25E
	for <grub-devel@archiver.kernel.org>; Thu, 28 Nov 2024 04:32:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGWCB-0001lP-Mm; Wed, 27 Nov 2024 23:32:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tGWC8-0001kh-GD
 for grub-devel@gnu.org; Wed, 27 Nov 2024 23:32:00 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tGWC5-0003BR-38
 for grub-devel@gnu.org; Wed, 27 Nov 2024 23:32:00 -0500
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-6d416a43160so4401356d6.1
 for <grub-devel@gnu.org>; Wed, 27 Nov 2024 20:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1732768316; x=1733373116; darn=gnu.org;
 h=cc:to:subject:message-id:date:in-reply-to:references:mime-version
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=xznZ5o6rk9Ywn3TK9pMc9JGkAhpCTE2DdWuBPeOyaKY=;
 b=QZuCPX8YFCFbf3yZ2MJZbzQ/8iajBCT2ab8JyljIWKJgBCiUyXpZ74D1XA+hs+hEHc
 TEqG4XZBS3M13jdDXHbn992Z9o37/Ugi+sgQnpvB4OXDuJ4O7NoAI+ideOSjZV523m3E
 6w7d9Sl/ag1UbO75rKwL/QD8b4H69k0kBLmyP0s88LPhLyhvpoug0sSNYf5FbPxpTxPm
 +FTxXqAgfOYvZanxR0qDPOu8JVSx9DjMYkcLDqH8TwnzWFjRcZM+qlAmRH6EBIwPLrDS
 ViiEnrESfAlkZTK61kA3TJ821PvUr9fkAdnYrurM4ZO7Oe9jbYnMZAEaodMj3ZBsWbor
 KZMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1732768316; x=1733373116;
 h=cc:to:subject:message-id:date:in-reply-to:references:mime-version
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xznZ5o6rk9Ywn3TK9pMc9JGkAhpCTE2DdWuBPeOyaKY=;
 b=VMkQKeBimkspgS293IGSfra30ztHLmAetsJT2nOOTRAe0sT3R1X8zNJTW0tmwHW34M
 3Y6rvq6ggN5cNyJ2iNjDVXi8vKiAgFRgrPLMZZ9bn8Lxi94SVnRv67AhhOXnocTPqnNz
 7mg+qFC74dsUVifmXP5hLtRTeS+1ZHFUEbJdhKk1dHoATODju+r2nwlr94Rsl+81tu9X
 XZrtWwQ2gCkcl560LqU/OdRAaxHQ2nCF7Qq+j+qzeOd2yhNg+k+GHL7ZYH3q0RvRZkLO
 bmSqlqkErCuDarOduDoeZOHHPMdoH0L/wMpqO36QHIRSfB6BHQfPGLwOnMUcsOWmayVf
 S72w==
X-Gm-Message-State: AOJu0Yz6QAVWPq0YyRcKcEy7dGCAE11EU3H1lsQM0yVrcIfFHq7hJuWh
 RPETgEOFJ0dGzAsu+K6GAgLiSGjIXUyM52a1ExWJ5zDq/hAVpiP/RKPyc0hwqRJjd2EHd8oEf3w
 LlEvhFXdC+XCgjhWAb61baGBGFmR5szOWg21rxg==
X-Gm-Gg: ASbGncuBjjB27erT3EKW/4prTnclDfV9PkXAb5QI252Nw1RojSHo1PgCuDlNrt1mJN5
 hIJnpmvVM6I4rALAUKaDO3kOl+STmVDZtsA==
X-Google-Smtp-Source: AGHT+IEYBM/uOurO4mrh60MC2xOKv1AVtXdr9p/8vrYaXXWoPvt7yl1hWUfAoa1kL65kR2yfILFKlrHyhiQUZQ4OyJI=
X-Received: by 2002:a05:6214:501d:b0:6d4:1ef0:ee3a with SMTP id
 6a1803df08f44-6d87297120fmr37159376d6.6.1732768315831; Wed, 27 Nov 2024
 20:31:55 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 27 Nov 2024 23:31:53 -0500
Mime-Version: 1.0
References: <20241111061719.25649-1-duanyayong@bytedance.com>
 <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
In-Reply-To: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
Date: Wed, 27 Nov 2024 23:31:53 -0500
Message-ID: <CAOfAXCH9z5BZwCm-Misdb02gStfKGb2P1przrMFOLgHup_tGjA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
 unreliable rdtsc instruction.
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=duanyayong@bytedance.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: =?utf-8?b?5q615Lqa5YuHIHZpYSBHcnViLWRldmVs?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>, grub-devel@gnu.org,
 shekairui@bytedance.com, jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Content-Type: multipart/mixed; boundary="===============4034461901354152087=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4034461901354152087==
Content-Type: multipart/alternative; boundary="000000000000f1941e0627f18fed"

--000000000000f1941e0627f18fed
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Daniel,

Thanks very much for your valuable comments.
For all your comments, I will reply case by case as follows:


   - Please wrap lines in the commit message. Now it is unreadable.

FYI, lines can be (a bit) longer than 80 chars...

   - *Yes, already wrapped commit message with a new patch, which*

*is sent before this mail.*


   - Could you point exact paragraph(s) explaining this in Intel SDM?
      - *Intel=C2=AE 64 and IA-32 Architectures*

*Software Developer=E2=80=99s Manual Volume 2B: 4-558 RDTSC=E2=80=94Read Ti=
me-Stamp Counter
& 4-560 RDTSCP=E2=80=94Read Time-Stamp Counter and Processor ID.*

   - *URL for* *Volume 2B:
**https://www.intel.com/content/www/us/en/developer/articles/technical/inte=
l-sdm.html
      <https://www.intel.com/content/www/us/en/developer/articles/technical=
/intel-sdm.html>*
      - *URL for full Manual:
**https://www.intel.com/content/www/us/en/developer/articles/technical/inte=
l-sdm.html
      <https://www.intel.com/content/www/us/en/developer/articles/technical=
/intel-sdm.html>*



   - How this applies to the AMD? Additionally, it seems to me we should
   check

for rdtscp instruction availability and fallback to rdtsc/lfence when
it is not present.

   - *A**bout this question, after reading the manual and related grub code
      again,*

*I think the grub_cpuid() function to be executed before "rdtsc"
instruction is enough*
*to make sure all previous instructions have been excuted before "rdtsc"
instruction.*
*But this grub menu issue is still reproduced. I think it is because we did
not ensure*
*serialization between "rdtsc" instruction and its subsequent instructions.
So I am*
*researching the two corrections below and doing related stress tests:*
*Patch 1:*
 grub_cpuid (0,a,b,c,d);
> -  /* Read TSC value.  We cannot use "=3DA", since this would use
> -     %rax on x86_64. */
> -  asm volatile ("rdtsc":"=3Da" (lo), "=3Dd" (hi));
> -
> +  /*
> +    Use the rdtscp command instead of RDTSC to provide better ordering
guarantees.
> +  */
> +  asm volatile ("rdtsc*;lfence*":"=3Da"(lo), "=3Dd"(hi));
>    return (((grub_uint64_t) hi) << 32) | lo;
>  }
*Patch 2:*
grub_cpuid (0,a,b,c,d);
> -  /* Read TSC value.  We cannot use "=3DA", since this would use
> -     %rax on x86_64. */
> -  asm volatile ("rdtsc":"=3Da" (lo), "=3Dd" (hi));
> -
> +  /*
> +    Use the rdtscp command instead of RDTSC to provide better ordering
guarantees.
> +  */
> +  asm volatile ("rdtsc":"=3Da"(lo), "=3Dd"(hi));
> +  *grub_cpuid (0,a,b,c,d);*
>    return (((grub_uint64_t) hi) << 32) | lo;
>  }


   - I think the grub-core/kern/i386/tsc_pmtimer.c fix should be in
   separate patch.
      - *Yes, a new separate patch has already been sent before this mail.*



   - Wrong coding style.
      - *The sent patch was fixed before this mail.*
      - *The upcoming patch about serialization instruction*

*adjustment will fix it also.*

If there are any other problems, please feel free to let me know.
Thanks for your time again.
-------------------------------------------------------------------
Best Regards,
=E6=AE=B5=E4=BA=9A=E5=8B=87  Data-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=
=9F
=E4=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=
=96=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F
-------------------------------------------------------------------
From: "Daniel Kiper"<dkiper@net-space.pl>
Date: Tue, Nov 26, 2024, 23:33
Subject: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
unreliable rdtsc instruction.
To: "Duan Yayong"<duanyayong@bytedance.com>
Cc: <grub-devel@gnu.org>, <shekairui@bytedance.com>, <
jinke.fan@bytedance.com>, <huchunhua.435@bytedance.com>, <
likunkun.123@bytedance.com>, "Li Yongqiang"<liyongqiang@huaqin.com>, "Sun
Ming"<simon.sun@huaqin.com>
On Mon, Nov 11, 2024 at 02:17:19PM +0800, Duan Yayong via Grub-devel wrote:
> This patch is used to fix grub menu gets stuck in server
> AC poweron/poweroff stress test of x86_64, which is reproduced with 1/200
> ratio. The root cause analysis as below:
>
> Q. What's the code logic?
> A. "grub_tsc_init" function will init tsc by setting grub_tsc_rate, which
call stack is:
>    grub_tsc_init -> grub_tsc_calibrate_from_pmtimer -> grub_divmod64
>    Among, "grub_divmod64" function needs "tsc_diff" as the second
parameter. In "grub_pmtimer_wait_count_tsc", we will call "grub_get_tsc"
function to get time stamp counter value to assign to "start_tsc" variable,
and get into "while(1)" loop space to get "end_tsc" variable value with
same function, after 3580 ticks, return "end_tsc - start_tsc". Actually,
"rdtsc" instruction will be called in "grub_get_tsc", but "rdtsc"
instruction is not reliable(for the reason see the next question), which
will cause "tsc_diff" to be a very big number larger than (1UL << 32) or a
negative number, so that grub_tsc_rate will be zero. When "run_menu"
function is startup, and calls "grub_tsc_get_time_ms" function to get
current time to check if timeout time reach, at this time,
"grub_tsc_get_time_ms" function will return zero due to zero
"grub_tsc_rate" variable, then grub menu gets stuck...

Please wrap lines in the commit message. Now it is unreadable.
FYI, lines can be (a bit) longer than 80 chars...

>
> Q. What's the difference between rdtsc and rdtscp instructions
> in x86_64 architecture? Here is more explanations from Intel
> Manual per check with Intel OS expert as below:

Could you point exact paragraph(s) explaining this in Intel SDM? How
this applies to the AMD? Additionally, it seems to me we should check
for rdtscp instruction availability and fallback to rdtsc/lfence when
it is not present.

> A. The RDTSC instruction is not a serializing instruction. It does not
necessarily wait until all previous instructions have been executedbefore
reading the counter. Similarly, subsequent instructions may begin execution
before the read operation is performed. The following items may guide
software seeking to order executions of RDTSC:
>   - If software requires RDTSC to be executed only after all previouss
instructions have executed and all previous loads are globally visible, 1
it can execute LFENCE immediately before RDTSC.
>   - If software requires RDTSC to be executed only after all previouss
instructions have executed and all previous loads and stores areglobally
visible, it can execute the sequence MFENCE;LFENCE immediately before
RDTSC.
>   - If software requires RDTSC to be executed prior to execution of any
sulbsequent instruction (including any memory accesses), it can execute the
sequence LFENCE immediately after RDTSC.
>
> A. The RDTSCP instruction is not a serializing instruction, but it does
wait until all previous instructions have executed and all previous loads
are globally visible. 1 But it does not wait for previous stores to be
globally visible, and subsequent instructions may begin execution before
the read operation is performed. The following items may guide
softwareseeking to order executions of RDTSCP:
>   - If software requires RDTSCP to be executed only after all previous
stores are globally visible, it can execute MFENCE immediatelybefore
RDTSCP.
>   - If software requires RDTSCP to be executed prior to execution of any
subsequent instruction (including any memory accesses), itcan execute
LFENCE immediately after RDTSCP.
>
> Q. Why do we do this fix?
>
> A. Changing "rdtsc" instruction to "rdtscp" to make sure do read counter
operation after previous instruction have executed and all previous loads
are globally visiable, that means we keep current and previous instruction
serializing; add "lfence" load barrier instruction after "rdrscp"
instruction, that means we keep current and subsequent instrution
serializing. So we must get correct tsc value in this timeout check
scenario.
>
> A. Adding "if (grub_tsc_rate =3D=3D 0)" judgement just in case other unkn=
own
instruction exception, so that
"grub_tsc_calibrate_from_pit||grub_tsc_calibrate_from_efi" getting
"grub_tsc_rate" methods have a opportunity to be performed but causing grub
menu stucking.
>
> A. After this change, we cannot reproduce this issue via 1060 AC
poweron/poweroff stress test cycles.
>
> Signed-off-by: Duan Yayong <duanyayong@bytedance.com>
> Signed-off-by: Li Yongqiang <liyongqiang@huaqin.com>
> Signed-off-by: Sun Ming <simon.sun@huaqin.com>
> ---
>  grub-core/kern/i386/tsc_pmtimer.c | 11 +++++++++++
>  include/grub/i386/tsc.h           |  8 ++++----
>  2 files changed, 15 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/i386/tsc_pmtimer.c
b/grub-core/kern/i386/tsc_pmtimer.c
> index 5c03c510a..04f7c2006 100644
> --- a/grub-core/kern/i386/tsc_pmtimer.c
> +++ b/grub-core/kern/i386/tsc_pmtimer.c
> @@ -143,5 +143,16 @@ grub_tsc_calibrate_from_pmtimer (void)
>    if (tsc_diff =3D=3D 0)
>      return 0;
>    grub_tsc_rate =3D grub_divmod64 ((1ULL << 32), tsc_diff, 0);
> +  /*
> +    Specifically, when the tsc_diff (end_tsc - start_tsc) is greater
than (1ULL << 32),
> +    the result of grub_divmod64() becomes zero, causing grub_tsc_rate to
always be zero.
> +    As a result, grub_tsc_get_time_ms() consistently returns zero, and
the grub menu
> +    countdown gets stuck. To resolve this, we return 0 to proceed to the
next calibration
> +    function when grub_tsc_rate is zero.
> +  */

Wrong coding style for comment [1]. Please fix it...

> +  if (grub_tsc_rate =3D=3D 0) {
> +    return 0;
> +  }
> +

I think the grub-core/kern/i386/tsc_pmtimer.c fix should be in separate
patch.

>    return 1;
>  }
> diff --git a/include/grub/i386/tsc.h b/include/grub/i386/tsc.h
> index 947e62fa1..543de93e0 100644
> --- a/include/grub/i386/tsc.h
> +++ b/include/grub/i386/tsc.h
> @@ -44,10 +44,10 @@ grub_get_tsc (void)
>    /* The CPUID instruction is a 'serializing' instruction, and
>       avoids out-of-order execution of the RDTSC instruction. */
>    grub_cpuid (0,a,b,c,d);
> -  /* Read TSC value.  We cannot use "=3DA", since this would use
> -     %rax on x86_64. */
> -  asm volatile ("rdtsc":"=3Da" (lo), "=3Dd" (hi));
> -
> +  /*
> +    Use the rdtscp command instead of RDTSC to provide better ordering
guarantees.
> +  */

Wrong coding style... [1]

> +  asm volatile ("rdtscp\n\t""lfence\n\t":"=3Da"(lo), "=3Dd"(hi));

This is a mess...

asm volatile ("rdtscp; lfence" : "=3Da" (lo), "=3Dd" (hi));

>    return (((grub_uint64_t) hi) << 32) | lo;
>  }

Daniel

[1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Comment=
s

--000000000000f1941e0627f18fed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.30.0_Yni9IVaV" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Hello Daniel,</d=
iv></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><d=
iv dir=3D"auto" style=3D"font-size:14px"><br></div></div><div style=3D"marg=
in-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"fo=
nt-size:14px">Thanks very much for your valuable comments.=C2=A0</div></div=
><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=
=3D"auto" style=3D"font-size:14px">For all your comments, I will reply case=
 by case as follows:</div></div><div style=3D"margin-top:4px;margin-bottom:=
4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><br></div><=
/div><ul start=3D"1" style=3D"margin-top:0px;margin-bottom:0px;margin-left:=
0px;padding-left:0px;list-style-position:inside"><li class=3D"temp-li bulle=
t1 font-size-14px" style=3D"line-height:1.6;margin-top:4px;margin-bottom:4p=
x;padding-left:0px;display:list-item;list-style-type:disc;font-size:14px;fo=
nt-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&=
quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Ya=
hei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color E=
moji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;;margin-le=
ft:0px;list-style-position:inside" dir=3D"auto"><span style=3D"font-size:14=
px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChinese=
Quote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quo=
t;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-seri=
f,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI S=
ymbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-=
color:rgb(255,255,255)">Please wrap lines in the commit message. Now it is =
unreadable.</span></span></span></span></li></ul><div style=3D"margin-top:4=
px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:=
14px"><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSaf=
ariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&q=
uot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot=
;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Sego=
e UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,3=
5,41)"><span style=3D"background-color:rgb(255,255,255)">FYI, lines can be =
(a bit) longer than 80 chars...</span></span></span></span></div></div><ul =
style=3D"margin-top:0px;margin-bottom:0px;margin-left:0px;padding-left:0px;=
list-style-position:inside"><ul start=3D"1" style=3D"margin:0px 0px 0px 24p=
x;padding-left:0px;list-style-position:inside"><li class=3D"temp-li bullet2=
" style=3D"line-height:1.6;margin-top:4px;margin-bottom:4px;padding-left:0p=
x;display:list-item;list-style-type:circle;font-size:14px;margin-left:0px;l=
ist-style-position:inside" dir=3D"auto"><b>Yes, already wrapped commit mess=
age with a new patch, which</b></li></ul></ul><div style=3D"margin-top:4px;=
margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14p=
x"><b>is sent before this mail.</b></div></div><div style=3D"margin-top:4px=
;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14=
px"><br></div></div><ul start=3D"1" style=3D"margin-top:0px;margin-bottom:0=
px;margin-left:0px;padding-left:0px;list-style-position:inside"><li class=
=3D"temp-li bullet1 font-size-14px" style=3D"line-height:1.6;margin-top:4px=
;margin-bottom:4px;padding-left:0px;display:list-item;list-style-type:disc;=
font-size:14px;font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuot=
e,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&=
quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&q=
uot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbo=
l&quot;;margin-left:0px;list-style-position:inside" dir=3D"auto"><span styl=
e=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmoj=
iFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quo=
t;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans G=
B&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;=
,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span sty=
le=3D"background-color:rgb(255,255,255)">Could you </span></span></span></s=
pan><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafar=
iFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quo=
t;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;H=
iragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe =
UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,=
41)"><span style=3D"background-color:rgb(255,255,255)">point</span></span><=
/span></span><span style=3D"font-size:14px"><span style=3D"font-family:Lark=
HackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica=
 Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Aria=
l,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&qu=
ot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:r=
gb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">=C2=A0exact=
 paragraph(s) explaining this in Intel SDM?=C2=A0</span></span></span></spa=
n></li><ul start=3D"1" style=3D"margin:0px 0px 0px 24px;padding-left:0px;li=
st-style-position:inside"><li class=3D"temp-li bullet2" style=3D"line-heigh=
t:1.6;margin-top:4px;margin-bottom:4px;padding-left:0px;display:list-item;l=
ist-style-type:circle;font-size:14px;margin-left:0px;list-style-position:in=
side" dir=3D"auto"><b>Intel=C2=AE 64 and IA-32 Architectures</b></li></ul><=
/ul><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div di=
r=3D"auto" style=3D"font-size:14px"><b>Software Developer=E2=80=99s Manual =
Volume 2B: 4-558 RDTSC=E2=80=94Read Time-Stamp Counter &amp; 4-560 RDTSCP=
=E2=80=94Read Time-Stamp Counter and Processor ID.</b></div></div><ul style=
=3D"margin-top:0px;margin-bottom:0px;margin-left:0px;padding-left:0px;list-=
style-position:inside"><ul start=3D"1" style=3D"margin:0px 0px 0px 24px;pad=
ding-left:0px;list-style-position:inside"><li class=3D"temp-li bullet2" sty=
le=3D"line-height:1.6;margin-top:4px;margin-bottom:4px;padding-left:0px;dis=
play:list-item;list-style-type:circle;font-size:14px;margin-left:0px;list-s=
tyle-position:inside" dir=3D"auto"><b><span style=3D"font-size:14px"><span =
style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-app=
le-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;M=
icrosoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Ap=
ple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot=
;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(=
255,255,255)">URL for</span></span></span></span></b><span style=3D"font-si=
ze:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkCh=
ineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang S=
C&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans=
-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe=
 UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"backgr=
ound-color:rgb(255,255,255)"><span>=C2=A0<wbr></span></span></span></span><=
/span><b>Volume 2B: </b><b><a class=3D"not-doclink" href=3D"https://www.int=
el.com/content/www/us/en/developer/articles/technical/intel-sdm.html" targe=
t=3D"_blank" rel=3D"noopener noreferrer" style=3D"text-decoration:none;colo=
r:rgb(20,86,240)">https://www.intel.com/content/www/us/en/developer/article=
s/technical/intel-sdm.html</a></b></li><li class=3D"temp-li bullet2" style=
=3D"line-height:1.6;margin-top:4px;margin-bottom:4px;padding-left:0px;displ=
ay:list-item;list-style-type:circle;font-size:14px;margin-left:0px;list-sty=
le-position:inside" dir=3D"auto"><b>URL for full Manual: </b><b><a class=3D=
"not-doclink" href=3D"https://www.intel.com/content/www/us/en/developer/art=
icles/technical/intel-sdm.html" target=3D"_blank" rel=3D"noopener noreferre=
r" style=3D"text-decoration:none;color:rgb(20,86,240)">https://www.intel.co=
m/content/www/us/en/developer/articles/technical/intel-sdm.html</a></b></li=
></ul></ul><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6">=
<div dir=3D"auto" style=3D"font-size:14px"><br></div></div><ul start=3D"1" =
style=3D"margin-top:0px;margin-bottom:0px;margin-left:0px;padding-left:0px;=
list-style-position:inside"><li class=3D"temp-li bullet1 font-size-14px" st=
yle=3D"line-height:1.6;margin-top:4px;margin-bottom:4px;padding-left:0px;di=
splay:list-item;list-style-type:disc;font-size:14px;font-family:LarkHackSaf=
ariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&q=
uot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot=
;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Sego=
e UI Emoji&quot;,&quot;Segoe UI Symbol&quot;;margin-left:0px;list-style-pos=
ition:inside" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"fo=
nt-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&=
quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Ya=
hei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color E=
moji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span st=
yle=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255=
)">How</span></span></span></span><span style=3D"font-size:14px"><span styl=
e=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-s=
ystem,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Micro=
soft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple =
Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><=
span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,=
255,255)">=C2=A0this </span></span></span></span><span style=3D"font-size:1=
4px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChines=
eQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&qu=
ot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-ser=
if,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI =
Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background=
-color:rgb(255,255,255)">applies</span></span></span></span><span style=3D"=
font-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont=
,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;Pin=
gFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quo=
t;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quo=
t;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D=
"background-color:rgb(255,255,255)">=C2=A0to</span></span></span></span><sp=
an style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,L=
arkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Taho=
ma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino=
 Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoj=
i&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><s=
pan style=3D"background-color:rgb(255,255,255)">=C2=A0the</span></span></sp=
an></span><span style=3D"font-size:14px"><span style=3D"font-family:LarkHac=
kSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Ne=
ue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&=
quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;=
Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(=
31,35,41)"><span style=3D"background-color:rgb(255,255,255)">=C2=A0AMD? Add=
itionally, it seems to me we should check</span></span></span></span></li><=
/ul><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div di=
r=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><span st=
yle=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple=
-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Mic=
rosoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Appl=
e Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"=
><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(25=
5,255,255)">for rdtscp instruction availability and fallback to rdtsc/lfenc=
e when</span></span></span></span></div></div><div style=3D"margin-top:4px;=
margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14p=
x"><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafari=
Font,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot=
;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hi=
ragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe U=
I Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,4=
1)"><span style=3D"background-color:rgb(255,255,255)">it is not present.</s=
pan></span></span></span></div></div><ul style=3D"margin-top:0px;margin-bot=
tom:0px;margin-left:0px;padding-left:0px;list-style-position:inside"><ul st=
art=3D"1" style=3D"margin:0px 0px 0px 24px;padding-left:0px;list-style-posi=
tion:inside"><li class=3D"temp-li bullet2 font-size-14px" style=3D"line-hei=
ght:1.6;margin-top:4px;margin-bottom:4px;padding-left:0px;display:list-item=
;list-style-type:circle;font-size:14px;font-family:LarkHackSafariFont,LarkE=
mojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&=
quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino San=
s GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&qu=
ot;,&quot;Segoe UI Symbol&quot;;margin-left:0px;list-style-position:inside"=
 dir=3D"auto"><b><span style=3D"font-size:14px"><span style=3D"font-family:=
LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helve=
tica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,=
Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;=
,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"col=
or:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">A</span=
></span></span></span></b><b><span style=3D"font-size:14px"><span style=3D"=
font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system=
,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft =
Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color=
 Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span =
style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,2=
55)">bout this question, after reading the manual and related grub code aga=
in,</span></span></span></span></b></li></ul></ul><div style=3D"margin-top:=
4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size=
:14px"><b><span style=3D"font-size:14px"><span style=3D"font-family:LarkHac=
kSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Ne=
ue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&=
quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;=
Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(=
31,35,41)"><span style=3D"background-color:rgb(255,255,255)">I think the gr=
ub_cpuid() function to be executed before &quot;rdtsc&quot; instruction is =
enough</span></span></span></span></b></div></div><div style=3D"margin-top:=
4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size=
:14px"><b><span style=3D"font-size:14px"><span style=3D"font-family:LarkHac=
kSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Ne=
ue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&=
quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;=
Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(=
31,35,41)"><span style=3D"background-color:rgb(255,255,255)">to make sure a=
ll previous instructions have been excuted before &quot;rdtsc&quot; instruc=
tion.</span></span></span></span></b></div></div><div style=3D"margin-top:4=
px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:=
14px"><b><span style=3D"font-size:14px"><span style=3D"font-family:LarkHack=
SafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neu=
e&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&q=
uot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;S=
egoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(3=
1,35,41)"><span style=3D"background-color:rgb(255,255,255)">But this grub m=
enu issue is still reproduced. I think it is because we did not ensure</spa=
n></span></span></span></b></div></div><div style=3D"margin-top:4px;margin-=
bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><b><=
span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont=
,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Ta=
homa,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragi=
no Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Em=
oji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)">=
<span style=3D"background-color:rgb(255,255,255)">serialization between &qu=
ot;rdtsc&quot; instruction and its subsequent instructions. So I am</span><=
/span></span></span></b></div></div><div style=3D"margin-top:4px;margin-bot=
tom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><b><spa=
n style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,La=
rkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahom=
a,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino =
Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji=
&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><sp=
an style=3D"background-color:rgb(255,255,255)">researching the two correcti=
ons below and doing related stress tests:</span></span></span></span></b></=
div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><=
div dir=3D"auto" style=3D"font-size:14px"><b><span style=3D"font-size:14px"=
><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuo=
te,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,=
&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&=
quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symb=
ol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-col=
or:rgb(255,255,255)">Patch 1:</span></span></span></span></b></div></div><d=
iv style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D=
"text-indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><b><spa=
n style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,La=
rkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahom=
a,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino =
Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji=
&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><sp=
an style=3D"background-color:rgb(255,255,255)"><span>=C2=A0<wbr></span></sp=
an></span></span></span></b><span style=3D"font-size:14px"><span style=3D"f=
ont-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,=
&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Y=
ahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color =
Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span s=
tyle=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,25=
5)">grub_cpuid (0,a,b,c,d);</span></span></span></span></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"text-=
indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><span style=
=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmoji=
Font,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot=
;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB=
&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,=
&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span styl=
e=3D"background-color:rgb(255,255,255)">&gt; -=C2=A0 /* Read TSC value.=C2=
=A0 We cannot use &quot;=3DA&quot;, since this would use</span></span></spa=
n></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-he=
ight:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"text-inden=
t" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font-family:L=
arkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvet=
ica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,A=
rial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,=
&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"colo=
r:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">&gt; - =
=C2=A0 =C2=A0 %rax on x86_64. */</span></span></span></span></div></div><di=
v style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"=
text-indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><span st=
yle=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEm=
ojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&q=
uot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans=
 GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quo=
t;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span s=
tyle=3D"background-color:rgb(255,255,255)">&gt; -=C2=A0 asm volatile (&quot=
;rdtsc&quot;:&quot;=3Da&quot; (lo), &quot;=3Dd&quot; (hi));</span></span></=
span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line=
-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"text-in=
dent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font-famil=
y:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Hel=
vetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot=
;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quo=
t;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"c=
olor:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">&gt; =
-</span></span></span></span></div></div><div style=3D"margin-top:4px;margi=
n-bottom:4px;line-height:1.6"><div style=3D"text-indent:2em;font-size:14px"=
 class=3D"text-indent" dir=3D"auto"><span style=3D"font-size:14px"><span st=
yle=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple=
-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Mic=
rosoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Appl=
e Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"=
><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(25=
5,255,255)">&gt; +=C2=A0 /*</span></span></span></span></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"text-=
indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><span style=
=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmoji=
Font,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot=
;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB=
&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,=
&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span styl=
e=3D"background-color:rgb(255,255,255)">&gt; + =C2=A0=C2=A0 Use the rdtscp =
command instead of RDTSC to provide better ordering guarantees.</span></spa=
n></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;=
line-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"tex=
t-indent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font-f=
amily:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot=
;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&=
quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji=
&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=
=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">=
&gt; +=C2=A0 */</span></span></span></span></div></div><div style=3D"margin=
-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"text-indent:2em;f=
ont-size:14px" class=3D"text-indent" dir=3D"auto"><span style=3D"font-size:=
14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChine=
seQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&q=
uot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-se=
rif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI=
 Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"backgroun=
d-color:rgb(255,255,255)">&gt; +=C2=A0 asm volatile (&quot;rdtsc</span></sp=
an></span></span><b><span style=3D"font-size:14px"><span style=3D"font-fami=
ly:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;He=
lvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quo=
t;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&qu=
ot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"=
color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">;lfe=
nce</span></span></span></span></b><span style=3D"font-size:14px"><span sty=
le=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-=
system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Micr=
osoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple=
 Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;">=
<span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255=
,255,255)">&quot;:&quot;=3Da&quot;(lo), &quot;=3Dd&quot;(hi));</span></span=
></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"text=
-indent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font-fa=
mily:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;=
Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&q=
uot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&=
quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=
=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">=
&gt; =C2=A0=C2=A0 return (((grub_uint64_t) hi) &lt;&lt; 32) | lo;</span></s=
pan></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4p=
x;line-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"t=
ext-indent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font=
-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&qu=
ot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahe=
i&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emo=
ji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span styl=
e=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)"=
>&gt;=C2=A0 }</span></span></span></span></div></div><div style=3D"margin-t=
op:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-s=
ize:14px"><b><span style=3D"font-size:14px"><span style=3D"font-family:Lark=
HackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica=
 Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Aria=
l,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&qu=
ot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:r=
gb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">Patch 2:</s=
pan></span></span></span></b></div></div><div style=3D"margin-top:4px;margi=
n-bottom:4px;line-height:1.6"><div style=3D"text-indent:2em;font-size:14px"=
 class=3D"text-indent" dir=3D"auto"><span style=3D"font-size:14px"><span st=
yle=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple=
-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Mic=
rosoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Appl=
e Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"=
><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(25=
5,255,255)">grub_cpuid (0,a,b,c,d);</span></span></span></span></div></div>=
<div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=
=3D"text-indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><spa=
n style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,La=
rkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahom=
a,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino =
Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji=
&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><sp=
an style=3D"background-color:rgb(255,255,255)">&gt; -=C2=A0 /* Read TSC val=
ue.=C2=A0 We cannot use &quot;=3DA&quot;, since this would use</span></span=
></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"text=
-indent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font-fa=
mily:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;=
Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&q=
uot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&=
quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=
=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">=
&gt; - =C2=A0 =C2=A0 %rax on x86_64. */</span></span></span></span></div></=
div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div st=
yle=3D"text-indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><=
span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont=
,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Ta=
homa,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragi=
no Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Em=
oji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)">=
<span style=3D"background-color:rgb(255,255,255)">&gt; -=C2=A0 asm volatile=
 (&quot;rdtsc&quot;:&quot;=3Da&quot; (lo), &quot;=3Dd&quot; (hi));</span></=
span></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4=
px;line-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=3D"=
text-indent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D"fon=
t-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&q=
uot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yah=
ei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Em=
oji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span sty=
le=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)=
">&gt; -</span></span></span></span></div></div><div style=3D"margin-top:4p=
x;margin-bottom:4px;line-height:1.6"><div style=3D"text-indent:2em;font-siz=
e:14px" class=3D"text-indent" dir=3D"auto"><span style=3D"font-size:14px"><=
span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote=
,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&q=
uot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&qu=
ot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol=
&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color=
:rgb(255,255,255)">&gt; +=C2=A0 /*</span></span></span></span></div></div><=
div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=
=3D"text-indent:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><spa=
n style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,La=
rkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahom=
a,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino =
Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji=
&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><sp=
an style=3D"background-color:rgb(255,255,255)">&gt; + =C2=A0=C2=A0 Use the =
rdtscp command instead of RDTSC to provide better ordering guarantees.</spa=
n></span></span></span></div></div><div style=3D"margin-top:4px;margin-bott=
om:4px;line-height:1.6"><div style=3D"text-indent:2em;font-size:14px" class=
=3D"text-indent" dir=3D"auto"><span style=3D"font-size:14px"><span style=3D=
"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-syste=
m,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft=
 Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Colo=
r Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span=
 style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,=
255)">&gt; +=C2=A0 */</span></span></span></span></div></div><div style=3D"=
margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"text-indent=
:2em;font-size:14px" class=3D"text-indent" dir=3D"auto"><span style=3D"font=
-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,Lar=
kChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFan=
g SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,s=
ans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Se=
goe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"bac=
kground-color:rgb(255,255,255)">&gt; +=C2=A0 asm volatile (&quot;rdtsc&quot=
;:&quot;=3Da&quot;(lo), &quot;=3Dd&quot;(hi));</span></span></span></span><=
/div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6">=
<div style=3D"text-indent:2em;font-size:14px" class=3D"text-indent" dir=3D"=
auto"><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSaf=
ariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&q=
uot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot=
;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Sego=
e UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,3=
5,41)"><span style=3D"background-color:rgb(255,255,255)">&gt; </span></span=
></span></span><span style=3D"font-size:14px"><span style=3D"font-family:La=
rkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helveti=
ca Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Ar=
ial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&=
quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color=
:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">+</span><=
/span></span></span><span style=3D"font-size:14px"><span style=3D"font-fami=
ly:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;He=
lvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quo=
t;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&qu=
ot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"=
color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)"><spa=
n>=C2=A0<wbr></span></span></span></span></span><span style=3D"font-size:14=
px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChinese=
Quote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quo=
t;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-seri=
f,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI S=
ymbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-=
color:rgb(255,255,255)"><span>=C2=A0<wbr></span></span></span></span></span=
><b><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafar=
iFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quo=
t;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;H=
iragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe =
UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,=
41)"><span style=3D"background-color:rgb(255,255,255)">grub_cpuid (0,a,b,c,=
d);</span></span></span></span></b></div></div><div style=3D"margin-top:4px=
;margin-bottom:4px;line-height:1.6"><div style=3D"text-indent:2em;font-size=
:14px" class=3D"text-indent" dir=3D"auto"><span style=3D"font-size:14px"><s=
pan style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,=
-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&qu=
ot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quo=
t;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&=
quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:=
rgb(255,255,255)">&gt; =C2=A0=C2=A0 return (((grub_uint64_t) hi) &lt;&lt; 3=
2) | lo;</span></span></span></span></div></div><div style=3D"margin-top:4p=
x;margin-bottom:4px;line-height:1.6"><div style=3D"text-indent:2em;font-siz=
e:14px" class=3D"text-indent" dir=3D"auto"><span style=3D"font-size:14px"><=
span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote=
,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&q=
uot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&qu=
ot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol=
&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color=
:rgb(255,255,255)">&gt;=C2=A0 }</span></span></span></span></div></div><div=
 style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"aut=
o" style=3D"font-size:14px"><br></div></div><ul start=3D"1" style=3D"margin=
-top:0px;margin-bottom:0px;margin-left:0px;padding-left:0px;list-style-posi=
tion:inside"><li class=3D"temp-li bullet1 font-size-14px" style=3D"line-hei=
ght:1.6;margin-top:4px;margin-bottom:4px;padding-left:0px;display:list-item=
;list-style-type:disc;font-size:14px;font-family:LarkHackSafariFont,LarkEmo=
jiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&qu=
ot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans =
GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot=
;,&quot;Segoe UI Symbol&quot;;margin-left:0px;list-style-position:inside" d=
ir=3D"auto"><span style=3D"font-size:14px"><span style=3D"font-family:LarkH=
ackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica =
Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial=
,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quo=
t;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rg=
b(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">I think the =
grub-core/kern/i386/tsc_pmtimer.c fix should be in separate patch.</span></=
span></span></span></li><ul start=3D"1" style=3D"margin:0px 0px 0px 24px;pa=
dding-left:0px;list-style-position:inside"><li class=3D"temp-li bullet2 fon=
t-size-14px" style=3D"line-height:1.6;margin-top:4px;margin-bottom:4px;padd=
ing-left:0px;display:list-item;list-style-type:circle;font-size:14px;font-f=
amily:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot=
;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&=
quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji=
&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;;margin-left:0=
px;list-style-position:inside" dir=3D"auto"><b><span style=3D"font-size:14p=
x"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQ=
uote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot=
;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif=
,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Sy=
mbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-c=
olor:rgb(255,255,255)">Yes, a new separate patch has already been sent befo=
re this mail.</span></span></span></span></b></li></ul></ul><div style=3D"m=
argin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D=
"font-size:14px"><br></div></div><ul start=3D"1" style=3D"margin-top:0px;ma=
rgin-bottom:0px;margin-left:0px;padding-left:0px;list-style-position:inside=
"><li class=3D"temp-li bullet1 font-size-14px" style=3D"line-height:1.6;mar=
gin-top:4px;margin-bottom:4px;padding-left:0px;display:list-item;list-style=
-type:disc;font-size:14px;font-family:LarkHackSafariFont,LarkEmojiFont,Lark=
ChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang=
 SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sa=
ns-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Seg=
oe UI Symbol&quot;;margin-left:0px;list-style-position:inside" dir=3D"auto"=
><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFo=
nt,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,=
Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hira=
gino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI =
Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)=
"><span style=3D"background-color:rgb(255,255,255)">W</span></span></span><=
/span><span style=3D"font-size:14px"><span style=3D"font-family:LarkHackSaf=
ariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&q=
uot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot=
;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Sego=
e UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,3=
5,41)"><span style=3D"background-color:rgb(255,255,255)">rong coding style.=
</span></span></span></span></li><ul start=3D"1" style=3D"margin:0px 0px 0p=
x 24px;padding-left:0px;list-style-position:inside"><li class=3D"temp-li bu=
llet2 font-size-14px" style=3D"line-height:1.6;margin-top:4px;margin-bottom=
:4px;padding-left:0px;display:list-item;list-style-type:circle;font-size:14=
px;font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-sys=
tem,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microso=
ft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Co=
lor Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;;marg=
in-left:0px;list-style-position:inside" dir=3D"auto"><b><span style=3D"font=
-size:14px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,Lar=
kChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFan=
g SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,s=
ans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Se=
goe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"bac=
kground-color:rgb(255,255,255)">The sent patch was fixed before this mail.<=
/span></span></span></span></b></li><li class=3D"temp-li bullet2 font-size-=
14px" style=3D"line-height:1.6;margin-top:4px;margin-bottom:4px;padding-lef=
t:0px;display:list-item;list-style-type:circle;font-size:14px;font-family:L=
arkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvet=
ica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,A=
rial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,=
&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;;margin-left:0px;list=
-style-position:inside" dir=3D"auto"><b><span style=3D"font-size:14px"><spa=
n style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-a=
pple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot=
;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;=
Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&qu=
ot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rg=
b(255,255,255)">The upcoming patch about serialization instruction</span></=
span></span></span></b></li></ul></ul><div style=3D"margin-top:4px;margin-b=
ottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><b><s=
pan style=3D"font-size:14px"><span style=3D"font-family:LarkHackSafariFont,=
LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;Helvetica Neue&quot;,Tah=
oma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragin=
o Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emo=
ji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D"color:rgb(31,35,41)"><=
span style=3D"background-color:rgb(255,255,255)">adjustment will fix it als=
o.</span></span></span></span></b></div></div><div style=3D"margin-top:4px;=
margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14p=
x"><br></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-heig=
ht:1.6"><div dir=3D"auto" style=3D"font-size:14px">If there are any other p=
roblems, please feel free to let me know.</div></div><div style=3D"margin-t=
op:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-s=
ize:14px">Thanks for your time again.</div></div><div style=3D"margin-top:4=
px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:=
14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial,helve=
tica,sans-serif"><span style=3D"color:rgb(31,35,41)">----------------------=
---------------------------------------------</span></span></span><span sty=
le=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div><div style=
=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" sty=
le=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-fa=
mily:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">Best R=
egards,</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr=
></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"f=
ont-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span=
 style=3D"color:rgb(31,35,41)">=E6=AE=B5=E4=BA=9A=E5=8B=87=C2=A0 Data-SYS-S=
TE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=9F</span></span></span><span style=3D"=
font-size:14px"><span>=C2=A0<wbr></span></span></div></div><div style=3D"ma=
rgin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"=
font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-family:a=
rial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">=E4=B8=8A=E6=
=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=96=B0=E6=B1=
=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F</span></span></span></div></div><div =
style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto=
" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"fo=
nt-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">-=
------------------------------------------------------------------</span></=
span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span><=
/div></div></div><div class=3D"history-quote-wrapper" id=3D"lark-mail-quote=
-173276824"><div><div id=3D"lark-mail-quote-173276592" class=3D"history-quo=
te-wrapper"><div class=3D"adit-html-block adit-html-block--collapsed" style=
=3D"border-left:none;padding-left:0px"><div><div style=3D"padding:12px;back=
ground:rgb(245,246,247);color:rgb(31,35,41);border-radius:4px;margin-top:24=
px;margin-bottom:12px" id=3D"lark-mail-meta-rTjtaiYJF" class=3D"adit-html-b=
lock__attr history-quote-meta-wrapper history-quote-gap-tag"><div id=3D"lar=
k-mail-quote-b7a54afac3b902c5ff9f22d4df4eef12"><div style=3D"word-break:bre=
ak-word"><div class=3D"lme-line-signal" style=3D""><span style=3D"white-spa=
ce:nowrap">From: </span> <span style=3D"white-space:nowrap">&quot;Daniel Ki=
per&quot;&lt;<a href=3D"mailto:dkiper@net-space.pl" style=3D"white-space:pr=
e-wrap;word-break:break-word;text-decoration:none;color:inherit" class=3D"q=
uote-head-meta-mailto">dkiper@net-space.pl</a>&gt;</span></div><div class=
=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">Date: </=
span> Tue, Nov 26, 2024, 23:33</div><div class=3D"lme-line-signal" style=3D=
""><span style=3D"white-space:nowrap">Subject: </span> [External] Re: [PATC=
H] BugFix: grub menu gets stuck due to unreliable rdtsc instruction.</div><=
div class=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap"=
>To: </span> <span style=3D"white-space:nowrap">&quot;Duan Yayong&quot;&lt;=
<a href=3D"mailto:duanyayong@bytedance.com" style=3D"white-space:pre-wrap;w=
ord-break:break-word;text-decoration:none;color:inherit" class=3D"quote-hea=
d-meta-mailto">duanyayong@bytedance.com</a>&gt;</span></div><div class=3D"l=
me-line-signal" style=3D""><span style=3D"white-space:nowrap">Cc: </span> <=
span style=3D"white-space:nowrap">&lt;<a href=3D"mailto:grub-devel@gnu.org"=
 style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;c=
olor:inherit" class=3D"quote-head-meta-mailto">grub-devel@gnu.org</a>&gt;</=
span>, <span style=3D"white-space:nowrap">&lt;<a href=3D"mailto:shekairui@b=
ytedance.com" style=3D"white-space:pre-wrap;word-break:break-word;text-deco=
ration:none;color:inherit" class=3D"quote-head-meta-mailto">shekairui@byted=
ance.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;<a href=3D"=
mailto:jinke.fan@bytedance.com" style=3D"white-space:pre-wrap;word-break:br=
eak-word;text-decoration:none;color:inherit" class=3D"quote-head-meta-mailt=
o">jinke.fan@bytedance.com</a>&gt;</span>, <span style=3D"white-space:nowra=
p">&lt;<a href=3D"mailto:huchunhua.435@bytedance.com" style=3D"white-space:=
pre-wrap;word-break:break-word;text-decoration:none;color:inherit" class=3D=
"quote-head-meta-mailto">huchunhua.435@bytedance.com</a>&gt;</span>, <span =
style=3D"white-space:nowrap">&lt;<a href=3D"mailto:likunkun.123@bytedance.c=
om" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:non=
e;color:inherit" class=3D"quote-head-meta-mailto">likunkun.123@bytedance.co=
m</a>&gt;</span>, <span style=3D"white-space:nowrap">&quot;Li Yongqiang&quo=
t;&lt;<a href=3D"mailto:liyongqiang@huaqin.com" style=3D"white-space:pre-wr=
ap;word-break:break-word;text-decoration:none;color:inherit" class=3D"quote=
-head-meta-mailto">liyongqiang@huaqin.com</a>&gt;</span>, <span style=3D"wh=
ite-space:nowrap">&quot;Sun Ming&quot;&lt;<a href=3D"mailto:simon.sun@huaqi=
n.com" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:=
none;color:inherit" class=3D"quote-head-meta-mailto">simon.sun@huaqin.com</=
a>&gt;</span></div></div></div></div><div><div class=3D"lme-line-signal">On=
 Mon, Nov 11, 2024 at 02:17:19PM +0800, Duan Yayong via Grub-devel wrote:
<br>&gt; This patch is used to fix grub menu gets stuck in server
<br>&gt; AC poweron/poweroff stress test of x86_64, which is reproduced wit=
h 1/200
<br>&gt; ratio. The root cause analysis as below:
<br>&gt;
<br>&gt; Q. What&#39;s the code logic?
<br>&gt; A. &quot;grub_tsc_init&quot; function will init tsc by setting gru=
b_tsc_rate, which call stack is:
<br>&gt; =C2=A0 =C2=A0grub_tsc_init -&gt; grub_tsc_calibrate_from_pmtimer -=
&gt; grub_divmod64
<br>&gt; =C2=A0 =C2=A0Among, &quot;grub_divmod64&quot; function needs &quot=
;tsc_diff&quot; as the second parameter. In &quot;grub_pmtimer_wait_count_t=
sc&quot;, we will call &quot;grub_get_tsc&quot; function to get time stamp =
counter value to assign to &quot;start_tsc&quot; variable, and get into &qu=
ot;while(1)&quot; loop space to get &quot;end_tsc&quot; variable value with=
 same function, after 3580 ticks, return &quot;end_tsc - start_tsc&quot;. A=
ctually, &quot;rdtsc&quot; instruction will be called in &quot;grub_get_tsc=
&quot;, but &quot;rdtsc&quot; instruction is not reliable(for the reason se=
e the next question), which will cause &quot;tsc_diff&quot; to be a very bi=
g number larger than (1UL &lt;&lt; 32) or a negative number, so that grub_t=
sc_rate will be zero. When &quot;run_menu&quot; function is startup, and ca=
lls &quot;grub_tsc_get_time_ms&quot; function to get current time to check =
if timeout time reach, at this time, &quot;grub_tsc_get_time_ms&quot; funct=
ion will return zero due to zero &quot;grub_tsc_rate&quot; variable, then g=
rub menu gets stuck...
<br>
<br>Please wrap lines in the commit message. Now it is unreadable.
<br>FYI, lines can be (a bit) longer than 80 chars...
<br>
<br>&gt;
<br>&gt; Q. What&#39;s the difference between rdtsc and rdtscp instructions
<br>&gt; in x86_64 architecture? Here is more explanations from Intel
<br>&gt; Manual per check with Intel OS expert as below:
<br>
<br>Could you point exact paragraph(s) explaining this in Intel SDM? How
<br>this applies to the AMD? Additionally, it seems to me we should check
<br>for rdtscp instruction availability and fallback to rdtsc/lfence when
<br>it is not present.
<br>
<br>&gt; A. The RDTSC instruction is not a serializing instruction. It does=
 not necessarily wait until all previous instructions have been executedbef=
ore reading the counter. Similarly, subsequent instructions may begin execu=
tion before the read operation is performed. The following items may guide =
software seeking to order executions of RDTSC:
<br>&gt; =C2=A0 - If software requires RDTSC to be executed only after all =
previouss instructions have executed and all previous loads are globally vi=
sible, 1 it can execute LFENCE immediately before RDTSC.
<br>&gt; =C2=A0 - If software requires RDTSC to be executed only after all =
previouss instructions have executed and all previous loads and stores areg=
lobally visible, it can execute the sequence MFENCE;LFENCE immediately befo=
re RDTSC.
<br>&gt; =C2=A0 - If software requires RDTSC to be executed prior to execut=
ion of any sulbsequent instruction (including any memory accesses), it can =
execute the sequence LFENCE immediately after RDTSC.
<br>&gt;
<br>&gt; A. The RDTSCP instruction is not a serializing instruction, but it=
 does wait until all previous instructions have executed and all previous l=
oads are globally visible. 1 But it does not wait for previous stores to be=
 globally visible, and subsequent instructions may begin execution before t=
he read operation is performed. The following items may guide softwareseeki=
ng to order executions of RDTSCP:
<br>&gt; =C2=A0 - If software requires RDTSCP to be executed only after all=
 previous stores are globally visible, it can execute MFENCE immediatelybef=
ore RDTSCP.
<br>&gt; =C2=A0 - If software requires RDTSCP to be executed prior to execu=
tion of any subsequent instruction (including any memory accesses), itcan e=
xecute LFENCE immediately after RDTSCP.
<br>&gt;
<br>&gt; Q. Why do we do this fix?
<br>&gt;
<br>&gt; A. Changing &quot;rdtsc&quot; instruction to &quot;rdtscp&quot; to=
 make sure do read counter operation after previous instruction have execut=
ed and all previous loads are globally visiable, that means we keep current=
 and previous instruction serializing; add &quot;lfence&quot; load barrier =
instruction after &quot;rdrscp&quot; instruction, that means we keep curren=
t and subsequent instrution serializing. So we must get correct tsc value i=
n this timeout check scenario.
<br>&gt;
<br>&gt; A. Adding &quot;if (grub_tsc_rate =3D=3D 0)&quot; judgement just i=
n case other unknown instruction exception, so that &quot;grub_tsc_calibrat=
e_from_pit||grub_tsc_calibrate_from_efi&quot; getting &quot;grub_tsc_rate&q=
uot; methods have a opportunity to be performed but causing grub menu stuck=
ing.
<br>&gt;
<br>&gt; A. After this change, we cannot reproduce this issue via 1060 AC p=
oweron/poweroff stress test cycles.
<br>&gt;
<br><span>&gt; Signed-off-by: Duan Yayong &lt;<a href=3D"mailto:duanyayong@=
bytedance.com" target=3D"_blank">duanyayong@bytedance.com</a>&gt;
</span><br><span>&gt; Signed-off-by: Li Yongqiang &lt;<a href=3D"mailto:liy=
ongqiang@huaqin.com" target=3D"_blank">liyongqiang@huaqin.com</a>&gt;
</span><br><span>&gt; Signed-off-by: Sun Ming &lt;<a href=3D"mailto:simon.s=
un@huaqin.com" target=3D"_blank">simon.sun@huaqin.com</a>&gt;
</span><br>&gt; ---
<br>&gt; =C2=A0grub-core/kern/i386/tsc_pmtimer.c | 11 +++++++++++
<br>&gt; =C2=A0include/grub/i386/tsc.h =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
 =C2=A08 ++++----
<br>&gt; =C2=A02 files changed, 15 insertions(+), 4 deletions(-)
<br>&gt;
<br>&gt; diff --git a/grub-core/kern/i386/tsc_pmtimer.c b/grub-core/kern/i3=
86/tsc_pmtimer.c
<br>&gt; index 5c03c510a..04f7c2006 100644
<br>&gt; --- a/grub-core/kern/i386/tsc_pmtimer.c
<br>&gt; +++ b/grub-core/kern/i386/tsc_pmtimer.c
<br>&gt; @@ -143,5 +143,16 @@ grub_tsc_calibrate_from_pmtimer (void)
<br>&gt; =C2=A0 =C2=A0if (tsc_diff =3D=3D 0)
<br>&gt; =C2=A0 =C2=A0 =C2=A0return 0;
<br>&gt; =C2=A0 =C2=A0grub_tsc_rate =3D grub_divmod64 ((1ULL &lt;&lt; 32), =
tsc_diff, 0);
<br>&gt; + =C2=A0/*
<br>&gt; + =C2=A0 =C2=A0Specifically, when the tsc_diff (end_tsc - start_ts=
c) is greater than (1ULL &lt;&lt; 32),
<br>&gt; + =C2=A0 =C2=A0the result of grub_divmod64() becomes zero, causing=
 grub_tsc_rate to always be zero.
<br>&gt; + =C2=A0 =C2=A0As a result, grub_tsc_get_time_ms() consistently re=
turns zero, and the grub menu
<br>&gt; + =C2=A0 =C2=A0countdown gets stuck. To resolve this, we return 0 =
to proceed to the next calibration
<br>&gt; + =C2=A0 =C2=A0function when grub_tsc_rate is zero.
<br>&gt; + =C2=A0*/
<br>
<br>Wrong coding style for comment [1]. Please fix it...
<br>
<br>&gt; + =C2=A0if (grub_tsc_rate =3D=3D 0) {
<br>&gt; + =C2=A0 =C2=A0return 0;
<br>&gt; + =C2=A0}
<br>&gt; +
<br>
<br>I think the grub-core/kern/i386/tsc_pmtimer.c fix should be in separate=
 patch.
<br>
<br>&gt; =C2=A0 =C2=A0return 1;
<br>&gt; =C2=A0}
<br>&gt; diff --git a/include/grub/i386/tsc.h b/include/grub/i386/tsc.h
<br>&gt; index 947e62fa1..543de93e0 100644
<br>&gt; --- a/include/grub/i386/tsc.h
<br>&gt; +++ b/include/grub/i386/tsc.h
<br>&gt; @@ -44,10 +44,10 @@ grub_get_tsc (void)
<br>&gt; =C2=A0 =C2=A0/* The CPUID instruction is a &#39;serializing&#39; i=
nstruction, and
<br>&gt; =C2=A0 =C2=A0 =C2=A0 avoids out-of-order execution of the RDTSC in=
struction. */
<br>&gt; =C2=A0 =C2=A0grub_cpuid (0,a,b,c,d);
<br>&gt; - =C2=A0/* Read TSC value.=C2=A0 We cannot use &quot;=3DA&quot;, s=
ince this would use
<br>&gt; - =C2=A0 =C2=A0 %rax on x86_64. */
<br>&gt; - =C2=A0asm volatile (&quot;rdtsc&quot;:&quot;=3Da&quot; (lo), &qu=
ot;=3Dd&quot; (hi));
<br>&gt; -
<br>&gt; + =C2=A0/*
<br>&gt; + =C2=A0 =C2=A0Use the rdtscp command instead of RDTSC to provide =
better ordering guarantees.
<br>&gt; + =C2=A0*/
<br>
<br>Wrong coding style... [1]
<br>
<br>&gt; + =C2=A0asm volatile (&quot;rdtscp\n\t&quot;&quot;lfence\n\t&quot;=
:&quot;=3Da&quot;(lo), &quot;=3Dd&quot;(hi));
<br>
<br>This is a mess...
<br>
<br>asm volatile (&quot;rdtscp; lfence&quot; : &quot;=3Da&quot; (lo), &quot=
;=3Dd&quot; (hi));
<br>
<br>&gt; =C2=A0 =C2=A0return (((grub_uint64_t) hi) &lt;&lt; 32) | lo;
<br>&gt; =C2=A0}
<br>
<br>Daniel
<br>
<br><span>[1] <a href=3D"https://www.gnu.org/software/grub/manual/grub-dev/=
grub-dev.html#Comments" target=3D"_blank">https://www.gnu.org/software/grub=
/manual/grub-dev/grub-dev.html#Comments</a></span><br></div></div></div></d=
iv></div></div></div></body></html>

--000000000000f1941e0627f18fed--


--===============4034461901354152087==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4034461901354152087==--

