Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A008C87FCA
	for <grub-devel@archiver.kernel.org>; Tue, 29 Jul 2025 21:55:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ugsHR-0000m3-5r; Tue, 29 Jul 2025 17:54:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hansolofalcon@att.net>)
 id 1ugqEG-0007OH-KL
 for grub-devel@gnu.org; Tue, 29 Jul 2025 15:43:22 -0400
Received: from sonic313-19.consmr.mail.bf2.yahoo.com ([74.6.133.193]
 helo=sonic.asd.mail.yahoo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <hansolofalcon@att.net>)
 id 1ugqED-0004tK-Jh
 for grub-devel@gnu.org; Tue, 29 Jul 2025 15:43:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=att.net; s=s1024;
 t=1753818189; bh=hp5FfYmUsXieHABpfBj41A68XjYiqS7uhfvuzcYqGgo=;
 h=From:To:Subject:Date:References:From:Subject:Reply-To;
 b=0eHV9NeLB7yEiJKs0+gjsmg3+RX4DLA0pQr6SZZdjHANx6fHrZyKCagve0dxQNRMKUpT64z4xq2b2FgmH/PC6HbysHH1qZO3EKA+HstImbFCPwqER32sexPLVMKVNVcVMI5yZOjqS7strc3eTS8Ov1FRmgFCDvvaaSYJ6FSaiLM=
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1753818189; bh=d1EwsUJnot4tdYbSpFonge/69cQvUgJnijv9+XUbvld=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject;
 b=tq/VIbKh/QAys41LApTXAsmnP3eyxyk/Lony0r9h5Si6VBRnuFi3LeHPHTeBQ7ecHVLgr1w6iJS8kt4gRcJAfZiABGcmxu9hrobTLv7hxj2AArxbt4EAbwXntLBRQeCYIjm/PEO28bwbDjcx7yRTwLd8xNXGbu6TEzXieR7Y0kskEBQZivfNtCyIzYcsfG+Wsw6LDo1HWh1dczvtjtcylTLXNfkQnnbp94NIVUY3jJH6uZ8xzzhL0FOro1impY1oSuW89S4w6swfexCEOkLC51uoLj+dEdAa8MHr1WaJ2bzDLv92hsNQ6xU+BYtZfRKv4zeEn+Bv0yolpKxi9r3GSg==
X-YMail-OSG: zVkbpswVM1k.8vij9HTZeqFz7tjOVMuAQ5061nJeSoYhr56QpUwAqV3ganuB9Yf
 PKOnNUq.di4MBUpp96659Za0UjIkAUiZWAG5xmivXgm5cYME_aVeL90N.bCQK7STcVqSBrtRD2yw
 hF692mT2dyQk5xQO1M6dXsPOvOixT3.l.wnyuTWWhQ1MKMi3o5g_V.i1yFtKJf1dz7rwsEjuBIwU
 QzJNM6AtbhfYw7jCgtRX9Cdt4pAL_S0XDYms9vGKe3L7WjJKDyV5TCUJiuNdDi3g0tp8kRWWOoTY
 r.Oq_PkQX0C172naKQYpM25bgvjfL4Ac_9hP2Xy5hpDYd8N3svf2aa.nZbkAm3iRHaBRjfLBZxyY
 60ecSzkR3XGlLvy_uNewuNlW6oInRFP_POqiZINuCLzeRtt0Co9g2XKXA2Gh88NFb.Wd75EKI2Mt
 aiytyLmh8kUo_l2MrTNoEAh6Sp3HxAwms6r6OfLsI9bOn2biKVkkbVSx3CvC5uMSpIOfLumbyC6v
 UGqvunFID69Vc7YIAcFOvVpjvkZRyQyfqxOrkSJ.wYzkQay0RtjvlO2qRIuwCuTMtWsgzfT8Vuel
 0TTJ8cMECZRNu_eCJW8s.X6TEm_Kat48vT8koRuI342qh2auZob1Z_LzU0CxzuzSmNBb5ENOJ9.4
 mpU1kyYzlSZdle87Y_rYE.OM.GyJpZyaByE8_junhqb_OWMqZDfNhwD07ffMPMVAm.UYdJrKcxFU
 v_XAQX2ywmnx8VOqsUrfZSC0gjRv3QvfWAlOTpBT4b62yJ.oIFfeskKk5G1q_omnsAI.0HG_Jzc5
 GpRfVE30cyF4Qg8tr.fECBDWE2bSnTJGQepaoWm_vVfALRy6j8GysCZ1cWXGIGWzq9Dt11PqurvN
 YMt3Bq0T0PiQ3v7z.rlHBSCZW4gm8OiAyT70cMy_dCS1LixiFU4ZycPunGxzbkni9Fw6SDXtDnq9
 jb5AcY7QuMp5leUBN1uHwsUOoui4Vp6_3Jm_AOBD_4FYuUkC8INxSDaROk10ZITkN4YAn0WfmNHm
 cNOcs.9b6swq8lTBkVpO3Zn8Y.YRSzQwct4rpmpXz_KTnBtSC_a5cS4c21CKMxNbskOLVAvLAP7z
 wLsmorGWYs3ht1_BVHIEQMAd1bDMS8n5gDnmOqscdd_SlAe6vuLxkMRHohQODH3r7ZwmePGwJdaB
 7wjdts3iK4.L2cycHKJsMY.Zc06fEGSsyHhnI75vZlF4LFvXCpij.hd2epFSeiJr7mJTHo46beOb
 pUGuulZkU_VZ.wqeSb9UIGH8nD9fQ4jIx30VpInd1Mz6aSyNF5mlh1zaJzLgRl3Dg2V9SahWVX5F
 m97GiLGz7AGUW1liEa9KtINqEH6kNt7L4AP.l0i6j1QKtc8acYhU53myYrbRxTSopiMBtON_E3f6
 loSAo9n2Mr9J8fb4KfiduXbRwTmREwFPoZIhBZwA3FyAVKtrLoeKXxasyugKNVxs.1uonUWzxI45
 eYT8OUFYlHoFgxwSdiipeZRuJxA3baHCI_Z6WoU93t9KK23staxr.vF5jogVF7ex4Slozherjwv8
 DOD1MAcnPi9v4oykxNTo8fMJM_stgEtNiJTZEdB50EjJugQ2UVbDAOW82t7EGV0ExUdhIFFBwzKt
 JlpeeuLZgqr_Nl6Yaqph_F4uSC_Lc2Ox0Oh3hMpZ_6VIQYAYXZqNceI_etf0CZaUIfqxD7cNJXWn
 jSz1YEevOICUeFZULRZ1sNySbjwBgmbOPvv75dLYqmmLIy2zA97XAKh4EQiUWRSSl0sFBXzUQbtv
 DPTxA2A3qPwYqWNlwL7.CIdFf.jKUWnxsAZgXHXK.uM.KzWARPJHF3u9wXpiA5x7RT0oO8Rij60d
 qxGJNTuL3WGInI7XJnUdPBTsCMlx51m7TcLA6N8GapNhp.yUoFzup_ZF.rcTSORCWQGqFy6K0cwh
 8nbgFKpzKEsMX3enuizYSHWM6c78qNfA7gMScezPQP30iKWG9P4Y4XyzYBpkxcGDytSVU34GU6db
 hN2o_YtoPEli1C05K1SQKrSv1RkBk42O5wtmrHKdd4T4k_9yiwGEvhJ7jXA9Bil8arlw_u7yRbt7
 .9ciliSp.ZmY7CFhy0PlItOhl0K952pxCnCko5PAE3I7wEIRqrYGcUKEUaU3QenBCEQZJtGxeSoT
 PcRNcT6XC11ioO12_3N8ZFtHImR0SA0xyBiDK98hEzkntYsKhgIaYHr2AwwvdZrkQ561QpKM0o3D
 tToODPkAvw2Y0DKwXUppAfbC.F9im3nndvxa1CQ--
X-Sonic-MF: <hansolofalcon@att.net>
X-Sonic-ID: 3225f235-9ac8-485e-8835-ad6d28f1882c
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Jul 2025 19:43:09 +0000
Received: by hermes--production-bf1-689c4795f-d5h84 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 5d10a61e24c62313ac081b4c0c10c6ff; 
 Tue, 29 Jul 2025 19:43:06 +0000 (UTC)
From: <hansolofalcon@att.net>
To: <grub-devel@gnu.org>
Subject: Test please
Date: Tue, 29 Jul 2025 15:43:04 -0400
Message-ID: <001a01dc00c1$01158d30$0340a790$@att.net>
MIME-Version: 1.0
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AdwAwL4SZPoK8kXlTAGqkp4YgFXhEw==
Content-Language: en-us
X-Antivirus: Norton (VPS 250729-10, 7/29/2025), Outbound message
X-Antivirus-Status: Clean
References: <001a01dc00c1$01158d30$0340a790$.ref@att.net>
Received-SPF: pass client-ip=74.6.133.193; envelope-from=hansolofalcon@att.net;
 helo=sonic.asd.mail.yahoo.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_20=-0.001, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGVzdCBvbmx5IGFzIHRoaXMgYWRkcmVzcyBpcyBiZWluZyBpZ25vcmVkIGJ5IHRoZSBjb21wYW55
IGFzIHRoZSBsaXN0IHRyaWVzCnRvIHNlbmQgdG8gbWUuCgotLS0tLQpHcmVnZyBMZXZpbmUgIGhh
bnNvbG9mYWxjb25AYXR0Lm5ldAoiSSdtIHN0aWxsIHNvIHNtYXJ0IEkgYW1hemUgZXZlbiBteXNl
bGYuIiwgSGFuIFNvbG8KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
