Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1DA1CC021B2
	for <grub-devel@archiver.kernel.org>; Tue, 25 Feb 2025 06:42:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmoda-0002Co-Ln; Tue, 25 Feb 2025 01:41:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tmodY-0002CZ-C1
 for grub-devel@gnu.org; Tue, 25 Feb 2025 01:41:48 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tmodT-0002ZQ-RU
 for grub-devel@gnu.org; Tue, 25 Feb 2025 01:41:48 -0500
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-7c07cd527e4so494928885a.3
 for <grub-devel@gnu.org>; Mon, 24 Feb 2025 22:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1740465699; x=1741070499; darn=gnu.org;
 h=cc:to:subject:message-id:date:in-reply-to:references:mime-version
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=pgQ2cNWAdi6oFlY5L7zmzRXQrcG4cvGHLrAu3GysQHo=;
 b=ZhscTOfslgR437eJ/MSg6BG/S16gExlZRrSu4c05mucG/s2wdEWygKhRb2qE6rptG7
 XRd0FQJAMfHsALR/CsVXsHcgo45gBX2NKA1l0zZuISEmp1XvOg9yhfxBvsG14a1vaREy
 Urr/wX+btLxe0w8LKqAz/L4Yfy3OAIgiogwVAAABrjcxhHvzYozMFTu1e4eqxWQ+FM4y
 Lcydt/aKzs3rMBqEoK3VvMjXYR9ebE0f/BId0Dvt+jza3GrFqpO3dEoX/Z3hqudN4GMm
 LL6Of5imdy5WW/zGqsJhkQxAwS6DISILyuIpwL5NQ9AbYwWiC3Fxr3Nx+seuj5QqAFAc
 mZWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740465699; x=1741070499;
 h=cc:to:subject:message-id:date:in-reply-to:references:mime-version
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=pgQ2cNWAdi6oFlY5L7zmzRXQrcG4cvGHLrAu3GysQHo=;
 b=pCCKdz35s7bCxEkMFWR4RY7MzNXj36oTDFT6LZeCndMTYq2vpKvxixawTBK8+/wPTL
 0DD9yY1aUIUJYa5S6WAqow7BkLcBCBmwikwrY+fb5j9Gjjk7UFvxK4kWnxvMtzJ+iiQq
 lhWJgeGeg+xL8ozdl1Q2/bxSLxzwPhzhxz7Iy2WAar0x8b0fj23bKmbEHCzP+tTRUovm
 9jAGFhj5vUCemw7I5gPrc784ZYWG19bL811swMeS8BmoRUQmYHTvSYaIAp3c3IdMzwRf
 tTYUGYmjJDDwX54FmOEOy5Nr28dvC+Tw3/ADj9cR8bNXFGGX96UnUiGILIhF8wMPzwsU
 Id4Q==
X-Gm-Message-State: AOJu0Yyf0jetdHNGzQgpYuot92X02W8q+cK7j3UR7wVU0B8HSHvP3AAh
 IX1VAbCJAyIwnuOUDNil6iG/dEZqo+VLYdUp4wGR5PFhqLr5Ui/YABDgIEq6zreXfM7XNt7izhP
 WlA+ZB7pZfE0ROi13N5FREPSzVHTJ+b95WUuYkg==
X-Gm-Gg: ASbGnctj5LZFDJx+GV/iMtKscpwQRyNdjJKvL5ErR7BpBQoVixzwm4kZstJJ6otcmhZ
 QQVAxgIAln4dFGeqaew376VHTzJrxrbI22/jCmXvteWAhmhsYMaobmKY6kxxEeoZtjCzG+edo2h
 +APoZoT/GO3A==
X-Google-Smtp-Source: AGHT+IEb4GcHQRkJroMnTQVnkHLieuu3z0shDmgjYTeD1JWNtb/04FA6UmTHeqmVBJXfZ4B35CSY/N74wo15/NgqJt8=
X-Received: by 2002:a05:620a:470d:b0:7c0:be0f:2dad with SMTP id
 af79cd13be357-7c0ceef9875mr2047171585a.21.1740465699056; Mon, 24 Feb 2025
 22:41:39 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 24 Feb 2025 22:41:38 -0800
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 24 Feb 2025 22:41:38 -0800
Mime-Version: 1.0
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
 <20241209064832.87166-1-duanyayong@bytedance.com>
 <20241219194736.pi42bgabi5bracrq@tomti.i.net-space.pl>
 <CAOfAXCEXCQq5r7wfvyxoyZNfDtgmG-oYxiZESBY+rAaGgbLFhQ@mail.gmail.com>
In-Reply-To: <CAOfAXCEXCQq5r7wfvyxoyZNfDtgmG-oYxiZESBY+rAaGgbLFhQ@mail.gmail.com>
Date: Mon, 24 Feb 2025 22:41:38 -0800
X-Gm-Features: AQ5f1JrX9UBzAjam3syvmzIu56ozgZDtygqCbu4ede6W4r-HS4NTnDqLmwZABgg
Message-ID: <CAOfAXCEEH1gC+NbG+9_w3fYgg3pCUs+Wf4HHQCCdMcxqZesOUQ@mail.gmail.com>
Subject: Re: [PATCH] BugFix: grub menu gets stuck due to unserialized rdtsc
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=duanyayong@bytedance.com; helo=mail-qk1-x733.google.com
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
Cc: =?UTF-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>,
 grub-devel <grub-devel@gnu.org>, shekairui@bytedance.com,
 jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Content-Type: multipart/mixed; boundary="===============4241424338738299834=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4241424338738299834==
Content-Type: multipart/alternative; boundary="000000000000bc894d062ef1bfe7"

--000000000000bc894d062ef1bfe7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Daniel,
May I know the *Merge Plan* of Grub Master branch?
From this time, we almost check grub master changes every day
and take enough patience to wait for the bugfix to be merged.
But we found the recent update of master branch has no our
two bugfix patches. If there are any extra problems, we sincerely hope
we can know it, so that we can plan our OS release.

Our two bugfix patches:
https://lists.gnu.org/archive/html/grub-devel/2024-11/msg00222.html
https://lists.gnu.org/archive/html/grub-devel/2025-01/msg00051.html

Looking forward to your reply.
-------------------------------------------------------------------
Best Regards,
Will Duan  Data-SYS-STE-OS
3F, T2B, Xinjiangwan Square, Douyin, Yangpu District, ShanghaiF
-------------------------------------------------------------------
From: "=E6=AE=B5=E4=BA=9A=E5=8B=87"<duanyayong@bytedance.com>
Date: Fri, Dec 20, 2024, 17:02
Subject: Re: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
unserialized rdtsc
To: "Daniel Kiper"<dkiper@net-space.pl>
Cc: <grub-devel@gnu.org>, <shekairui@bytedance.com>, <
jinke.fan@bytedance.com>, <huchunhua.435@bytedance.com>, <
likunkun.123@bytedance.com>, "Li Yongqiang"<liyongqiang@huaqin.com>, "Sun
Ming"<simon.sun@huaqin.com>
Got it. Thanks for your help Daniel!

-------------------------------------------------------------------
Best Regards,
=E6=AE=B5=E4=BA=9A=E5=8B=87  Data-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=
=9F
=E4=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=
=96=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F
-------------------------------------------------------------------
From: "Daniel Kiper"<dkiper@net-space.pl>
Date: Fri, Dec 20, 2024, 03:49
Subject: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
unserialized rdtsc
To: "Duan Yayong"<duanyayong@bytedance.com>
Cc: <grub-devel@gnu.org>, <shekairui@bytedance.com>, <
jinke.fan@bytedance.com>, <huchunhua.435@bytedance.com>, <
likunkun.123@bytedance.com>, "Li Yongqiang"<liyongqiang@huaqin.com>, "Sun
Ming"<simon.sun@huaqin.com>
On Mon, Dec 09, 2024 at 02:48:32PM +0800, Duan Yayong wrote:
> This patch is used to fix grub menu gets stuck in server
> AC poweron/poweroff stress test of x86_64, which is reproduced with 1/200
> ratio. The root cause analysis as below:
>
> Q:
> What's the code logic?
> A:
> "grub_tsc_init" function will init tsc by setting grub_tsc_rate,
> which call stack is:
>
>   grub_tsc_init -> grub_tsc_calibrate_from_pmtimer -> grub_divmod64
>
> Among, "grub_divmod64" function needs "tsc_diff" as the second parameter.
> In "grub_pmtimer_wait_count_tsc", we will call "grub_get_tsc" function to
> get time stamp counter value to assign to "start_tsc" variable, and get
> into "while(1)" loop space to get "end_tsc" variable value with same
> function, after 3580 ticks, return "end_tsc - start_tsc".
> Actually, "rdtsc" instruction will be called in "grub_get_tsc",
> but "rdtsc" instruction is not reliable(for the reason see the next
> question), which will cause "tsc_diff" to be a very big number larger
> than (1UL << 32) or a negative number, so that grub_tsc_rate will be
zero.
> When "run_menu" function is startup, and calls "grub_tsc_get_time_ms"
> function to get current time to check if timeout time reach, at this
time,
> "grub_tsc_get_time_ms" function will return zero due to zero
> "grub_tsc_rate" variable, then grub menu gets stuck...
>
> Q:
> What's the difference between rdtsc and rdtscp instructions
> in x86_64 architecture? Here is more explanations from
> Intel=C2=AE 64 and IA-32 Architectures Software Developer=E2=80=99s Manua=
l
> Volume 2B: https://cdrdv2.intel.com/v1/dl/getContent/671241.

I would suggest to add document version number next time.

> A:
> In page 4-558 -> RDTSC=E2=80=94Read Time-Stamp Counter:
>
> The RDTSC instruction is not a serializing instruction.
> It does not necessarily wait until all previous instructions
> have been executed before reading the counter.
> Similarly, subsequent instructions may begin execution before
> the read operation is performed. The following items may guide
> software seeking to order executions of RDTSC:
>   - If software requires RDTSC to be executed only after all previous
>     instructions have executed and all previous loads are globally
visible,
>     it can execute LFENCE immediately before RDTSC.
>   - If software requires RDTSC to be executed only after all previous
>     instructions have executed and all previous loads and stores are
globally
>     visible, it can execute the sequence MFENCE;LFENCE immediately before
>     RDTSC.
>   - If software requires RDTSC to be executed prior to execution of any
>     subsequent instruction (including any memory accesses), it can
execute
>     the sequence LFENCE immediately after RDTSC.
>
> A:
> In page 4-560 -> RDTSCP=E2=80=94Read Time-Stamp Counter and Processor ID:
>
> The RDTSCP instruction is not a serializing instruction,
> but it does wait until all previous instructions have executed and all
> previous loads are globally visible. 1 But it does not wait for previous
> stores to be globally visible, and subsequent instructions may begin
> execution before the read operation is performed. The following items
> may guide softwareseeking to order executions of RDTSCP:
>   - If software requires RDTSCP to be executed only after all previous
>     stores are globally visible, it can execute MFENCE immediately before
>     RDTSCP.
>   - If software requires RDTSCP to be executed prior to execution of any
>     subsequent instruction (including any memory accesses), itcan execute
>     LFENCE immediately after RDTSCP.
>
> Q:
> Why there is a cpuid serilizing instruction before rdtsc instruction,
> but "grub_get_tsc" still cannot work as expect?
>
> A:
> >From Intel=C2=AE 64 and IA-32 Architectures Software Developer's
> Manual Volume 2A: Instruction Set Reference, A-L:
> https://cdrdv2.intel.com/v1/dl/getContent/671199

Ditto...

> In page 3-222 -> CPUID=E2=80=94CPU Identification:
> "CPUID" can be executed at any privilege level to serialize instruction
execution.
> Serializing instruction execution guarantees that any modifications to
flags,
> registers, and memory for previous instructions are completed before
> the next instruction is fetched and executed.
>
> So we only kept the instruction "rdtsc" and its previous instruction in
order
> currently. But it is still out-of-order possibility between rdtsc
> instruction and its subsequent instruction.
>
> Q:
> Why do we do this fix?
>
> A:
> In the one hand, Add "cpuid" instruction after "rdtsc" instruction
> to make sure "rdtsc" instruction to be executed prior to execution
> of any subsequent instruction, about serializing execution that all
> previous instructions have been executed before "rdtsc", there is a
> "cpuid" usage in original code.
> In the other hand, using "cpuid" instruction ranther than "lfence"
> can make sure a forward compatibility for previous HW.
>
> Base this fix, we did 1500 cycles power on/off stress test, and
> did not reproduce this issue again.
>
> Signed-off-by: Duan Yayong <duanyayong@bytedance.com>
> Signed-off-by: Li Yongqiang <liyongqiang@huaqin.com>
> Signed-off-by: Sun Ming <simon.sun@huaqin.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> ---
>  include/grub/i386/tsc.h | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/include/grub/i386/tsc.h b/include/grub/i386/tsc.h
> index 947e62fa1..1814704fc 100644
> --- a/include/grub/i386/tsc.h
> +++ b/include/grub/i386/tsc.h
> @@ -47,6 +47,12 @@ grub_get_tsc (void)
>    /* Read TSC value.  We cannot use "=3DA", since this would use
>       %rax on x86_64. */
>    asm volatile ("rdtsc":"=3Da" (lo), "=3Dd" (hi));
> +  /* Add CPUID instruction after rdtsc instruction to ensure
> +   * rdtsc instruction's execution is prior to subsequent
> +   * instruction to avoid out-of-order bewteen rdtsc and
> +   * its subsequent instruction.
> +   */
> +  grub_cpuid (0,a,b,c,d);

Wrong coding style for comment and code. I will fix both for you this
time...

Daniel

--000000000000bc894d062ef1bfe7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.37.0_eHggjyDR" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Hello Daniel,</d=
iv></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><d=
iv dir=3D"auto" style=3D"font-size:14px">May I know the <b>Merge Plan</b>=
=C2=A0of Grub Master branch?=C2=A0</div></div><div style=3D"margin-top:4px;=
margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14p=
x">From this time, we almost check grub master changes every day</div></div=
><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=
=3D"auto" style=3D"font-size:14px">and take enough patience to wait for the=
 bugfix to be merged.</div></div><div style=3D"margin-top:4px;margin-bottom=
:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">But we fou=
nd the recent update of master branch has no our</div></div><div style=3D"m=
argin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D=
"font-size:14px">two bugfix patches. If there are any extra problems, we si=
ncerely hope</div></div><div style=3D"margin-top:4px;margin-bottom:4px;line=
-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">we can know it, so =
that we can plan our OS release.</div></div><div style=3D"margin-top:4px;ma=
rgin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"=
><br></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height=
:1.6"><div dir=3D"auto" style=3D"font-size:14px">Our two bugfix patches:</d=
iv></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><d=
iv dir=3D"auto" style=3D"font-size:14px"><a class=3D"not-doclink" href=3D"h=
ttps://lists.gnu.org/archive/html/grub-devel/2024-11/msg00222.html" target=
=3D"_blank" rel=3D"noopener noreferrer" style=3D"text-decoration:none;color=
:rgb(20,86,240)">https://lists.gnu.org/archive/html/grub-devel/2024-11/msg0=
0222.html</a></div></div><div style=3D"margin-top:4px;margin-bottom:4px;lin=
e-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><a class=3D"not-do=
clink" href=3D"https://lists.gnu.org/archive/html/grub-devel/2025-01/msg000=
51.html" target=3D"_blank" rel=3D"noopener noreferrer" style=3D"text-decora=
tion:none;color:rgb(20,86,240)">https://lists.gnu.org/archive/html/grub-dev=
el/2025-01/msg00051.html</a></div></div><div style=3D"margin-top:4px;margin=
-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><br=
></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6=
"><div dir=3D"auto" style=3D"font-size:14px">Looking forward to your reply.=
</div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"=
><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px">=
<span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color=
:rgb(31,35,41)">-----------------------------------------------------------=
--------</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wb=
r></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;=
line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"=
font-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><spa=
n style=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255=
,255)">Best Regards,</span></span></span></span><span style=3D"font-size:14=
px"><span style=3D"font-family:LarkHackSafariFont,LarkEmojiFont,LarkChinese=
Quote,-apple-system,&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quo=
t;,&quot;Microsoft Yahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-seri=
f,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI S=
ymbol&quot;"><span style=3D"color:rgb(31,35,41)"><span style=3D"background-=
color:rgb(255,255,255)"><span>=C2=A0<wbr></span></span></span></span></span=
></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6=
"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"=
><span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"colo=
r:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">Will Dua=
n=C2=A0 Data-SYS-STE-OS</span></span></span></span></div></div><div style=
=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" sty=
le=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-fa=
mily:&quot;PingFang SC&quot;,&quot;Segoe UI&quot;,Arial,&quot;Microsoft YaH=
ei&quot;,=E5=BE=AE=E8=BD=AF=E9=9B=85=E9=BB=91,=E5=AE=8B=E4=BD=93,sans-serif=
"><span style=3D"color:rgb(42,47,69)"><span style=3D"background-color:rgb(2=
55,255,255)">3F, T2B, Xinjiangwan Square, Douyin, Yangpu District, Shanghai=
</span></span></span></span><span style=3D"font-size:14px"><span style=3D"f=
ont-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">=
F</span></span></span></div></div><div style=3D"margin-top:4px;margin-botto=
m:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span sty=
le=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif=
"><span style=3D"color:rgb(31,35,41)">-------------------------------------=
------------------------------</span></span></span><span style=3D"font-size=
:14px"><span>=C2=A0<wbr></span></span></div></div></div><div class=3D"histo=
ry-quote-wrapper" id=3D"lark-mail-quote-174046562"><div><div style=3D"borde=
r-left:none;padding-left:0px" class=3D"adit-html-block adit-html-block--col=
lapsed"><div><div class=3D"adit-html-block__attr history-quote-meta-wrapper=
 history-quote-gap-tag" id=3D"lark-mail-meta-M9VC8fiD4" style=3D"padding:12=
px;background:rgb(245,246,247);color:rgb(31,35,41);border-radius:4px;margin=
-top:24px;margin-bottom:12px"><div id=3D"lark-mail-quote-e040b23d9c09f365bc=
3bff6bf16b80eb"><div style=3D"word-break:break-word"><div style=3D"" class=
=3D"lme-line-signal"><span style=3D"white-space:nowrap">From: </span> <span=
 style=3D"white-space:nowrap">&quot;=E6=AE=B5=E4=BA=9A=E5=8B=87&quot;&lt;<a=
 class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:=
break-word;text-decoration:none;color:inherit" href=3D"mailto:duanyayong@by=
tedance.com">duanyayong@bytedance.com</a>&gt;</span></div><div style=3D"" c=
lass=3D"lme-line-signal"><span style=3D"white-space:nowrap">Date: </span> F=
ri, Dec 20, 2024, 17:02</div><div style=3D"" class=3D"lme-line-signal"><spa=
n style=3D"white-space:nowrap">Subject: </span> Re: [External] Re: [PATCH] =
BugFix: grub menu gets stuck due to unserialized rdtsc</div><div style=3D""=
 class=3D"lme-line-signal"><span style=3D"white-space:nowrap">To: </span> <=
span style=3D"white-space:nowrap">&quot;Daniel Kiper&quot;&lt;<a class=3D"q=
uote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word;=
text-decoration:none;color:inherit" href=3D"mailto:dkiper@net-space.pl">dki=
per@net-space.pl</a>&gt;</span></div><div style=3D"" class=3D"lme-line-sign=
al"><span style=3D"white-space:nowrap">Cc: </span> <span style=3D"white-spa=
ce:nowrap">&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre=
-wrap;word-break:break-word;text-decoration:none;color:inherit" href=3D"mai=
lto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;</span>, <span style=3D"w=
hite-space:nowrap">&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-s=
pace:pre-wrap;word-break:break-word;text-decoration:none;color:inherit" hre=
f=3D"mailto:shekairui@bytedance.com">shekairui@bytedance.com</a>&gt;</span>=
, <span style=3D"white-space:nowrap">&lt;<a class=3D"quote-head-meta-mailto=
" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;=
color:inherit" href=3D"mailto:jinke.fan@bytedance.com">jinke.fan@bytedance.=
com</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;<a class=3D"quot=
e-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word;tex=
t-decoration:none;color:inherit" href=3D"mailto:huchunhua.435@bytedance.com=
">huchunhua.435@bytedance.com</a>&gt;</span>, <span style=3D"white-space:no=
wrap">&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap=
;word-break:break-word;text-decoration:none;color:inherit" href=3D"mailto:l=
ikunkun.123@bytedance.com">likunkun.123@bytedance.com</a>&gt;</span>, <span=
 style=3D"white-space:nowrap">&quot;Li Yongqiang&quot;&lt;<a class=3D"quote=
-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word;text=
-decoration:none;color:inherit" href=3D"mailto:liyongqiang@huaqin.com">liyo=
ngqiang@huaqin.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&quot=
;Sun Ming&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space=
:pre-wrap;word-break:break-word;text-decoration:none;color:inherit" href=3D=
"mailto:simon.sun@huaqin.com">simon.sun@huaqin.com</a>&gt;</span></div></di=
v></div></div><div><div><div style=3D"word-break:break-word" id=3D"editor_v=
ersion_7.33.0_SdQhqI5y"><div style=3D"margin-top:4px;margin-bottom:4px;line=
-height:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-s=
ignal">Got it. Thanks for your help Daniel!</div></div><div style=3D"margin=
-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-size:14px" d=
ir=3D"auto" class=3D"lme-line-signal"><br></div></div><div style=3D"margin-=
top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-size:14px" di=
r=3D"auto" class=3D"lme-line-signal"><span style=3D"font-size:14px"><span s=
tyle=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31=
,35,41)">------------------------------------------------------------------=
-</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></spa=
n></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-he=
ight:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-sign=
al"><span style=3D"font-size:14px"><span style=3D"font-family:arial,helveti=
ca,sans-serif"><span style=3D"color:rgb(31,35,41)">Best Regards,</span></sp=
an></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></d=
iv></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><d=
iv style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-signal"><span st=
yle=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,sans-seri=
f"><span style=3D"color:rgb(31,35,41)">=E6=AE=B5=E4=BA=9A=E5=8B=87=C2=A0 Da=
ta-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=9F</span></span></span><span s=
tyle=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-=
size:14px" dir=3D"auto" class=3D"lme-line-signal"><span style=3D"font-size:=
14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D=
"color:rgb(31,35,41)">=E4=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=
=BA=E6=8A=96=E9=9F=B3=E6=96=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F</=
span></span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4=
px;line-height:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme=
-line-signal"><span style=3D"font-size:14px"><span style=3D"font-family:ari=
al,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">--------------=
-----------------------------------------------------</span></span></span><=
span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div></=
div><div id=3D"lark-mail-quote-173468526" class=3D"history-quote-wrapper"><=
div><div class=3D"adit-html-block adit-html-block--collapsed" style=3D"bord=
er-left:none;padding-left:0px"><div><div style=3D"padding:12px;background:r=
gb(245,246,247);color:rgb(31,35,41);border-radius:4px;margin-top:24px;margi=
n-bottom:12px" id=3D"lark-mail-meta-41h6rU5b8" class=3D"adit-html-block__at=
tr history-quote-meta-wrapper"><div id=3D"lark-mail-quote-1d6486ba0426a5ffc=
885aef18a4d4aa8"><div style=3D"word-break:break-word"><div class=3D"lme-lin=
e-signal" style=3D""><span style=3D"white-space:nowrap">From: </span> <span=
 style=3D"white-space:nowrap">&quot;Daniel Kiper&quot;&lt;<a rel=3D"nofollo=
w noopener noreferrer" href=3D"mailto:dkiper@net-space.pl" style=3D"white-s=
pace:pre-wrap;word-break:break-word;text-decoration:none;color:inherit" cla=
ss=3D"quote-head-meta-mailto">dkiper@net-space.pl</a>&gt;</span></div><div =
class=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">Dat=
e: </span> Fri, Dec 20, 2024, 03:49</div><div class=3D"lme-line-signal" sty=
le=3D""><span style=3D"white-space:nowrap">Subject: </span> [External] Re: =
[PATCH] BugFix: grub menu gets stuck due to unserialized rdtsc</div><div cl=
ass=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">To: <=
/span> <span style=3D"white-space:nowrap">&quot;Duan Yayong&quot;&lt;<a rel=
=3D"nofollow noopener noreferrer" href=3D"mailto:duanyayong@bytedance.com" =
style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;co=
lor:inherit" class=3D"quote-head-meta-mailto">duanyayong@bytedance.com</a>&=
gt;</span></div><div class=3D"lme-line-signal" style=3D""><span style=3D"wh=
ite-space:nowrap">Cc: </span> <span style=3D"white-space:nowrap">&lt;<a rel=
=3D"nofollow noopener noreferrer" href=3D"mailto:grub-devel@gnu.org" style=
=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;color:i=
nherit" class=3D"quote-head-meta-mailto">grub-devel@gnu.org</a>&gt;</span>,=
 <span style=3D"white-space:nowrap">&lt;<a rel=3D"nofollow noopener norefer=
rer" href=3D"mailto:shekairui@bytedance.com" style=3D"white-space:pre-wrap;=
word-break:break-word;text-decoration:none;color:inherit" class=3D"quote-he=
ad-meta-mailto">shekairui@bytedance.com</a>&gt;</span>, <span style=3D"whit=
e-space:nowrap">&lt;<a rel=3D"nofollow noopener noreferrer" href=3D"mailto:=
jinke.fan@bytedance.com" style=3D"white-space:pre-wrap;word-break:break-wor=
d;text-decoration:none;color:inherit" class=3D"quote-head-meta-mailto">jink=
e.fan@bytedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;=
<a rel=3D"nofollow noopener noreferrer" href=3D"mailto:huchunhua.435@byteda=
nce.com" style=3D"white-space:pre-wrap;word-break:break-word;text-decoratio=
n:none;color:inherit" class=3D"quote-head-meta-mailto">huchunhua.435@byteda=
nce.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;<a rel=3D"no=
follow noopener noreferrer" href=3D"mailto:likunkun.123@bytedance.com" styl=
e=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;color:=
inherit" class=3D"quote-head-meta-mailto">likunkun.123@bytedance.com</a>&gt=
;</span>, <span style=3D"white-space:nowrap">&quot;Li Yongqiang&quot;&lt;<a=
 rel=3D"nofollow noopener noreferrer" href=3D"mailto:liyongqiang@huaqin.com=
" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;=
color:inherit" class=3D"quote-head-meta-mailto">liyongqiang@huaqin.com</a>&=
gt;</span>, <span style=3D"white-space:nowrap">&quot;Sun Ming&quot;&lt;<a r=
el=3D"nofollow noopener noreferrer" href=3D"mailto:simon.sun@huaqin.com" st=
yle=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;colo=
r:inherit" class=3D"quote-head-meta-mailto">simon.sun@huaqin.com</a>&gt;</s=
pan></div></div></div></div><div><div class=3D"lme-line-signal">On Mon, Dec=
 09, 2024 at 02:48:32PM +0800, Duan Yayong wrote:
<br>&gt; This patch is used to fix grub menu gets stuck in server
<br>&gt; AC poweron/poweroff stress test of x86_64, which is reproduced wit=
h 1/200
<br>&gt; ratio. The root cause analysis as below:
<br>&gt;
<br>&gt; Q:
<br>&gt; What&#39;s the code logic?
<br>&gt; A:
<br>&gt; &quot;grub_tsc_init&quot; function will init tsc by setting grub_t=
sc_rate,
<br>&gt; which call stack is:
<br>&gt;
<br>&gt; =C2=A0 grub_tsc_init -&gt; grub_tsc_calibrate_from_pmtimer -&gt; g=
rub_divmod64
<br>&gt;
<br>&gt; Among, &quot;grub_divmod64&quot; function needs &quot;tsc_diff&quo=
t; as the second parameter.
<br>&gt; In &quot;grub_pmtimer_wait_count_tsc&quot;, we will call &quot;gru=
b_get_tsc&quot; function to
<br>&gt; get time stamp counter value to assign to &quot;start_tsc&quot; va=
riable, and get
<br>&gt; into &quot;while(1)&quot; loop space to get &quot;end_tsc&quot; va=
riable value with same
<br>&gt; function, after 3580 ticks, return &quot;end_tsc - start_tsc&quot;=
.
<br>&gt; Actually, &quot;rdtsc&quot; instruction will be called in &quot;gr=
ub_get_tsc&quot;,
<br>&gt; but &quot;rdtsc&quot; instruction is not reliable(for the reason s=
ee the next
<br>&gt; question), which will cause &quot;tsc_diff&quot; to be a very big =
number larger
<br>&gt; than (1UL &lt;&lt; 32) or a negative number, so that grub_tsc_rate=
 will be zero.
<br>&gt; When &quot;run_menu&quot; function is startup, and calls &quot;gru=
b_tsc_get_time_ms&quot;
<br>&gt; function to get current time to check if timeout time reach, at th=
is time,
<br>&gt; &quot;grub_tsc_get_time_ms&quot; function will return zero due to =
zero
<br>&gt; &quot;grub_tsc_rate&quot; variable, then grub menu gets stuck...
<br>&gt;
<br>&gt; Q:
<br>&gt; What&#39;s the difference between rdtsc and rdtscp instructions
<br>&gt; in x86_64 architecture? Here is more explanations from
<br>&gt; Intel=C2=AE 64 and IA-32 Architectures Software Developer=E2=80=99=
s Manual
<br><span>&gt; Volume 2B: <a rel=3D"nofollow noopener noreferrer" href=3D"h=
ttps://cdrdv2.intel.com/v1/dl/getContent/671241.">https://cdrdv2.intel.com/=
v1/dl/getContent/671241.</a>
</span><br>
<br>I would suggest to add document version number next time.
<br>
<br>&gt; A:
<br>&gt; In page 4-558 -&gt; RDTSC=E2=80=94Read Time-Stamp Counter:
<br>&gt;
<br>&gt; The RDTSC instruction is not a serializing instruction.
<br>&gt; It does not necessarily wait until all previous instructions
<br>&gt; have been executed before reading the counter.
<br>&gt; Similarly, subsequent instructions may begin execution before
<br>&gt; the read operation is performed. The following items may guide
<br>&gt; software seeking to order executions of RDTSC:
<br>&gt; =C2=A0 - If software requires RDTSC to be executed only after all =
previous
<br>&gt; =C2=A0 =C2=A0 instructions have executed and all previous loads ar=
e globally visible,
<br>&gt; =C2=A0 =C2=A0 it can execute LFENCE immediately before RDTSC.
<br>&gt; =C2=A0 - If software requires RDTSC to be executed only after all =
previous
<br>&gt; =C2=A0 =C2=A0 instructions have executed and all previous loads an=
d stores are globally
<br>&gt; =C2=A0 =C2=A0 visible, it can execute the sequence MFENCE;LFENCE i=
mmediately before
<br>&gt; =C2=A0 =C2=A0 RDTSC.
<br>&gt; =C2=A0 - If software requires RDTSC to be executed prior to execut=
ion of any
<br>&gt; =C2=A0 =C2=A0 subsequent instruction (including any memory accesse=
s), it can execute
<br>&gt; =C2=A0 =C2=A0 the sequence LFENCE immediately after RDTSC.
<br>&gt;
<br>&gt; A:
<br>&gt; In page 4-560 -&gt; RDTSCP=E2=80=94Read Time-Stamp Counter and Pro=
cessor ID:
<br>&gt;
<br>&gt; The RDTSCP instruction is not a serializing instruction,
<br>&gt; but it does wait until all previous instructions have executed and=
 all
<br>&gt; previous loads are globally visible. 1 But it does not wait for pr=
evious
<br>&gt; stores to be globally visible, and subsequent instructions may beg=
in
<br>&gt; execution before the read operation is performed. The following it=
ems
<br>&gt; may guide softwareseeking to order executions of RDTSCP:
<br>&gt; =C2=A0 - If software requires RDTSCP to be executed only after all=
 previous
<br>&gt; =C2=A0 =C2=A0 stores are globally visible, it can execute MFENCE i=
mmediately before
<br>&gt; =C2=A0 =C2=A0 RDTSCP.
<br>&gt; =C2=A0 - If software requires RDTSCP to be executed prior to execu=
tion of any
<br>&gt; =C2=A0 =C2=A0 subsequent instruction (including any memory accesse=
s), itcan execute
<br>&gt; =C2=A0 =C2=A0 LFENCE immediately after RDTSCP.
<br>&gt;
<br>&gt; Q:
<br>&gt; Why there is a cpuid serilizing instruction before rdtsc instructi=
on,
<br>&gt; but &quot;grub_get_tsc&quot; still cannot work as expect?
<br>&gt;
<br>&gt; A:
<br>&gt; &gt;From Intel=C2=AE 64 and IA-32 Architectures Software Developer=
&#39;s
<br>&gt; Manual Volume 2A: Instruction Set Reference, A-L:
<br><span>&gt; <a rel=3D"nofollow noopener noreferrer" href=3D"https://cdrd=
v2.intel.com/v1/dl/getContent/671199">https://cdrdv2.intel.com/v1/dl/getCon=
tent/671199</a>
</span><br>
<br>Ditto...
<br>
<br>&gt; In page 3-222 -&gt; CPUID=E2=80=94CPU Identification:
<br>&gt; &quot;CPUID&quot; can be executed at any privilege level to serial=
ize instruction execution.
<br>&gt; Serializing instruction execution guarantees that any modification=
s to flags,
<br>&gt; registers, and memory for previous instructions are completed befo=
re
<br>&gt; the next instruction is fetched and executed.
<br>&gt;
<br>&gt; So we only kept the instruction &quot;rdtsc&quot; and its previous=
 instruction in order
<br>&gt; currently. But it is still out-of-order possibility between rdtsc
<br>&gt; instruction and its subsequent instruction.
<br>&gt;
<br>&gt; Q:
<br>&gt; Why do we do this fix?
<br>&gt;
<br>&gt; A:
<br>&gt; In the one hand, Add &quot;cpuid&quot; instruction after &quot;rdt=
sc&quot; instruction
<br>&gt; to make sure &quot;rdtsc&quot; instruction to be executed prior to=
 execution
<br>&gt; of any subsequent instruction, about serializing execution that al=
l
<br>&gt; previous instructions have been executed before &quot;rdtsc&quot;,=
 there is a
<br>&gt; &quot;cpuid&quot; usage in original code.
<br>&gt; In the other hand, using &quot;cpuid&quot; instruction ranther tha=
n &quot;lfence&quot;
<br>&gt; can make sure a forward compatibility for previous HW.
<br>&gt;
<br>&gt; Base this fix, we did 1500 cycles power on/off stress test, and
<br>&gt; did not reproduce this issue again.
<br>&gt;
<br><span>&gt; Signed-off-by: Duan Yayong &lt;<a rel=3D"nofollow noopener n=
oreferrer" href=3D"mailto:duanyayong@bytedance.com">duanyayong@bytedance.co=
m</a>&gt;
</span><br><span>&gt; Signed-off-by: Li Yongqiang &lt;<a rel=3D"nofollow no=
opener noreferrer" href=3D"mailto:liyongqiang@huaqin.com">liyongqiang@huaqi=
n.com</a>&gt;
</span><br><span>&gt; Signed-off-by: Sun Ming &lt;<a rel=3D"nofollow noopen=
er noreferrer" href=3D"mailto:simon.sun@huaqin.com">simon.sun@huaqin.com</a=
>&gt;
</span><br>
<br><span>Reviewed-by: Daniel Kiper &lt;<a rel=3D"nofollow noopener norefer=
rer" href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt=
;
</span><br>
<br>&gt; ---
<br>&gt; =C2=A0include/grub/i386/tsc.h | 6 ++++++
<br>&gt; =C2=A01 file changed, 6 insertions(+)
<br>&gt;
<br>&gt; diff --git a/include/grub/i386/tsc.h b/include/grub/i386/tsc.h
<br>&gt; index 947e62fa1..1814704fc 100644
<br>&gt; --- a/include/grub/i386/tsc.h
<br>&gt; +++ b/include/grub/i386/tsc.h
<br>&gt; @@ -47,6 +47,12 @@ grub_get_tsc (void)
<br>&gt; =C2=A0 =C2=A0/* Read TSC value.=C2=A0 We cannot use &quot;=3DA&quo=
t;, since this would use
<br>&gt; =C2=A0 =C2=A0 =C2=A0 %rax on x86_64. */
<br>&gt; =C2=A0 =C2=A0asm volatile (&quot;rdtsc&quot;:&quot;=3Da&quot; (lo)=
, &quot;=3Dd&quot; (hi));
<br>&gt; + =C2=A0/* Add CPUID instruction after rdtsc instruction to ensure
<br>&gt; + =C2=A0 * rdtsc instruction&#39;s execution is prior to subsequen=
t
<br>&gt; + =C2=A0 * instruction to avoid out-of-order bewteen rdtsc and
<br>&gt; + =C2=A0 * its subsequent instruction.
<br>&gt; + =C2=A0 */
<br>&gt; + =C2=A0grub_cpuid (0,a,b,c,d);
<br>
<br>Wrong coding style for comment and code. I will fix both for you this t=
ime...
<br>
<br>Daniel<br></div></div></div></div></div></div></div></div></div></div><=
/div></div></body></html>

--000000000000bc894d062ef1bfe7--


--===============4241424338738299834==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4241424338738299834==--

