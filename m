Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 655B410F2851
	for <grub-devel@archiver.kernel.org>; Fri, 27 Mar 2026 16:48:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w6ALI-0008Gh-Kg; Fri, 27 Mar 2026 12:47:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w6AK0-0007Eg-Gs
 for grub-devel@gnu.org; Fri, 27 Mar 2026 12:46:17 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w6AJy-0003eo-Ko
 for grub-devel@gnu.org; Fri, 27 Mar 2026 12:46:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1774629962;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/vGvo9Ez5rkNrWVHksuMHm+bQ2t8fFdPEF82Y/282MQ=;
 b=RS7Zr9qO7fxFVKcgYQCS2hpkHO++NlLNmx7C5W5ElMSGbdwj0Vnq/BGwpzCO6s+1Mm2x0k
 qd7MruK9np4uDlHH+xTXlU7sk4CNkoppMEsvTryoqDscLa5kWr/ZSGV08hjLP5oIW4n8Rf
 Ctli8wwSyLOABwG9rdWUbpAnl1lvtA0=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-615-j2McYQjPN_yhUZuvqbuWrg-1; Fri, 27 Mar 2026 12:46:00 -0400
X-MC-Unique: j2McYQjPN_yhUZuvqbuWrg-1
X-Mimecast-MFC-AGG-ID: j2McYQjPN_yhUZuvqbuWrg_1774629960
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-89c4a339b6bso71888486d6.0
 for <grub-devel@gnu.org>; Fri, 27 Mar 2026 09:46:00 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774629960; x=1775234760;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/vGvo9Ez5rkNrWVHksuMHm+bQ2t8fFdPEF82Y/282MQ=;
 b=kBkZPKQIamCwIiZAFbG0qAvTXct7lJARbN25wmL75jZSFKEYoCpbQ6Oj9s8YapM2mW
 1vTypxNlq8zbNpKkqAQT/TwfchmDadutvbzs6QUpNiiCSdFYqMiNYEAZ0710oJfQGCA0
 DeaYUb8LbZIreyqTb1MpDVfJwQ5wi2zMp1RqTqeis59TGoFMvQG7Z2JmMRjXcwEe7vNZ
 zFH+psy14CU8+Y9Y80o7yXGVJ3icZRgQ+V33xEy49Z3h3XHy1gywkHW4HrfYcH1W7rqi
 OizRiCvHyRRy3hTCOfD6ciBkawdo4pD4nQRg6TO2e+7zczDdZtVmtqeVrfkeBQs2YSVB
 OO5A==
X-Gm-Message-State: AOJu0YynsRQnIYAFnC4Ubqn1TS2swIMTpbWjLSk17j4kUmhvl9YaDBvC
 KM6wjT2vsc/Tou60tYF7uXTf8282lttavcbq/02LdEU3C/xtAaN8Lrzaucn2PwxXqmlKaxfgQdG
 vX/H1P0RvP5GAPpcaocIdQrdGpJ4x7mssJwhEHJXD3Es/oAfLGnB88Cl3aNqNwcSLtisVWy07vQ
 76w53/ms++EdDIJKSdtI7Um4SjCsCp5VSjEtM2xpCy
X-Gm-Gg: ATEYQzyl9N/gPi2nmjjcQylEhfU+B9ALehYkI/1CWIIunQ8EWwqVjOfnniHDjjS4YcP
 P+XjWK8ZXKHVLiT/1OgGV+QB367+DPV2QBeTC7aH0kmkPq+cD0WddLksyiYERBa8sK2mku/RRna
 9mHqDSOUgFSo4HSt59+EfBkyyBwGbLJH5Brmf+veeMbHEvRo+ANgWscyZMWOlDeM166It4RQKii
 IY8jBxv
X-Received: by 2002:ad4:5ba4:0:b0:89c:8792:d50c with SMTP id
 6a1803df08f44-89cddf311d9mr88706176d6.29.1774629959726; 
 Fri, 27 Mar 2026 09:45:59 -0700 (PDT)
X-Received: by 2002:ad4:5ba4:0:b0:89c:8792:d50c with SMTP id
 6a1803df08f44-89cddf311d9mr88705716d6.29.1774629959242; Fri, 27 Mar 2026
 09:45:59 -0700 (PDT)
MIME-Version: 1.0
References: <20260327112750.3704422-1-mike.malyshev@gmail.com>
In-Reply-To: <20260327112750.3704422-1-mike.malyshev@gmail.com>
Date: Fri, 27 Mar 2026 10:45:48 -0600
X-Gm-Features: AQROBzCJP7mRYWnCP4XH-uIUpR9OHGl4Fm60Sd0P4NYWdEfhuiZYE1u3zXd5Hms
Message-ID: <CACF7NTjSn0HVYz=kiY8djH35=zYX_SDTAd=-NNQSm3ayyat1aw@mail.gmail.com>
Subject: Re: [PATCH] tpm: include EFI status code in "unknown TPM error"
 message
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BqIY1ZRHSCVdW6O8uA6cpdKkTwflBPibHrWDxY8D6Xc_1774629960
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 Mikhail Malyshev <mike.malyshev@gmail.com>
Content-Type: multipart/mixed; boundary="===============6135809671101067119=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6135809671101067119==
Content-Type: multipart/alternative; boundary="00000000000054264e064e043c8d"

--00000000000054264e064e043c8d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mikhail,

Please read this new document (just merged) to turn this contribution into
a MR.

https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING?ref=
_type=3Dheads

Let me know if you have any questions.



On Fri, Mar 27, 2026 at 7:58=E2=80=AFAM <mike.malyshev@gmail.com> wrote:

> From: Mikhail Malyshev <mike.malyshev@gmail.com>
>
> When grub_efi_log_event_status() encounters an EFI status code that
> doesn't match any known case, it prints the unhelpful generic "unknown
> TPM error" message, making root cause analysis impossible.
>
> This was observed on Dell R630 servers booting EVE OS, where the boot
> process gets stuck at the "unknown TPM error" prompt after a hardware
> watchdog reset. The watchdog performs a hard reset without allowing the
> TPM to cleanly shut down, leaving the TPM in an unexpected state on
> the next boot that returns an EFI status code outside the handled set.
>
> Include the raw EFI status value in hex so the actual code is visible
> in the GRUB output, enabling proper diagnosis.
>
> Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
> ---
>  grub-core/commands/efi/tpm.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
> index 1c4906403..6c1ae57a8 100644
> --- a/grub-core/commands/efi/tpm.c
> +++ b/grub-core/commands/efi/tpm.c
> @@ -149,7 +149,8 @@ grub_efi_log_event_status (grub_efi_status_t status)
>      case GRUB_EFI_NOT_FOUND:
>        return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("TPM unavailable"))=
;
>      default:
> -      return grub_error (grub_is_tpm_fail_fatal () ?
> GRUB_ERR_UNKNOWN_DEVICE : GRUB_ERR_NONE, N_("unknown TPM error"));
> +      return grub_error (grub_is_tpm_fail_fatal () ?
> GRUB_ERR_UNKNOWN_DEVICE : GRUB_ERR_NONE,
> +                        "unknown TPM error: 0x%lx", (unsigned long)
> status);
>      }
>  }
>
> --
> 2.43.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000054264e064e043c8d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Mikhail,<div><br><div>Please read this new document (ju=
st merged) to turn this contribution into a MR.=C2=A0</div><div><br></div><=
div><a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/C=
ONTRIBUTING?ref_type=3Dheads">https://gitlab.freedesktop.org/gnu-grub/grub/=
-/blob/master/CONTRIBUTING?ref_type=3Dheads</a></div><div><br></div><div>Le=
t me know if you have any questions.</div><div><br></div><div><br></div></d=
iv></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"l=
tr" class=3D"gmail_attr">On Fri, Mar 27, 2026 at 7:58=E2=80=AFAM &lt;<a hre=
f=3D"mailto:mike.malyshev@gmail.com">mike.malyshev@gmail.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">From: Mikhail M=
alyshev &lt;<a href=3D"mailto:mike.malyshev@gmail.com" target=3D"_blank">mi=
ke.malyshev@gmail.com</a>&gt;<br>
<br>
When grub_efi_log_event_status() encounters an EFI status code that<br>
doesn&#39;t match any known case, it prints the unhelpful generic &quot;unk=
nown<br>
TPM error&quot; message, making root cause analysis impossible.<br>
<br>
This was observed on Dell R630 servers booting EVE OS, where the boot<br>
process gets stuck at the &quot;unknown TPM error&quot; prompt after a hard=
ware<br>
watchdog reset. The watchdog performs a hard reset without allowing the<br>
TPM to cleanly shut down, leaving the TPM in an unexpected state on<br>
the next boot that returns an EFI status code outside the handled set.<br>
<br>
Include the raw EFI status value in hex so the actual code is visible<br>
in the GRUB output, enabling proper diagnosis.<br>
<br>
Signed-off-by: Mikhail Malyshev &lt;<a href=3D"mailto:mike.malyshev@gmail.c=
om" target=3D"_blank">mike.malyshev@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/efi/tpm.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c<br=
>
index 1c4906403..6c1ae57a8 100644<br>
--- a/grub-core/commands/efi/tpm.c<br>
+++ b/grub-core/commands/efi/tpm.c<br>
@@ -149,7 +149,8 @@ grub_efi_log_event_status (grub_efi_status_t status)<br=
>
=C2=A0 =C2=A0 =C2=A0case GRUB_EFI_NOT_FOUND:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_(&=
quot;TPM unavailable&quot;));<br>
=C2=A0 =C2=A0 =C2=A0default:<br>
-=C2=A0 =C2=A0 =C2=A0 return grub_error (grub_is_tpm_fail_fatal () ? GRUB_E=
RR_UNKNOWN_DEVICE : GRUB_ERR_NONE, N_(&quot;unknown TPM error&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (grub_is_tpm_fail_fatal () ? GRUB_E=
RR_UNKNOWN_DEVICE : GRUB_ERR_NONE,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;unknown TPM error: 0x%lx&quot;, (unsigned long) status);<b=
r>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
<br>
-- <br>
2.43.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000054264e064e043c8d--



--===============6135809671101067119==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6135809671101067119==--


