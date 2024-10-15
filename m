Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76618D1F9C6
	for <grub-devel@archiver.kernel.org>; Tue, 15 Oct 2024 20:02:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0nkD-0005RM-2O; Tue, 15 Oct 2024 16:02:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t0m1d-0000Qs-Bl
 for grub-devel@gnu.org; Tue, 15 Oct 2024 14:12:08 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t0m1b-0002Wh-H4
 for grub-devel@gnu.org; Tue, 15 Oct 2024 14:12:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1729015922;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Uv9ARCARog+Ai+AWrXyq2Rdu9qAlX+jxjOy1soi1kas=;
 b=ipzZaz3oXB6FkFTVZmj1zByoW7Oxb67UJKe1uv2cQ5BvOkM+7tyZ+H+DGtmmwj8OeRA5D4
 WSWvv2GElgD/5lo7U1MJviFoRiBfnUKghcTcb/7ahu6p23avVuRmJc2cVDhE0394E67yxo
 Tn2Lc74oeeLCrK3+ZqDM3rxO0R1TfZA=
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-367-DtMx5EqBMQSiyYvkUf-AYQ-1; Tue, 15 Oct 2024 14:10:17 -0400
X-MC-Unique: DtMx5EqBMQSiyYvkUf-AYQ-1
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-7c6b192a39bso4144753a12.2
 for <grub-devel@gnu.org>; Tue, 15 Oct 2024 11:10:17 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729015815; x=1729620615;
 h=mime-version:user-agent:content-transfer-encoding:date:cc:to:from
 :subject:message-id:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Uv9ARCARog+Ai+AWrXyq2Rdu9qAlX+jxjOy1soi1kas=;
 b=CWu8y79s4AFd1bNaxPV4823N9hA5p11HXc/Qs0EyLwOYbDHMvR4G7Q9y0tsoUpsmZ2
 ayR/LmftVMnjjbmW+2QXM63BOZxqI97crxltVKRWMhQzXplAqruBJGYP9ZPqyfjBVcDw
 BqyVRdL9CSpeuqahgmqofMZbTiLqudRgGw/JbCzbpiLU5AfIgH7T3/AAPRSm5+WmEkDU
 RqUQ6A9dmka5IwXEn8cvsjroWTAbxoQ7aORmrZxQcBQ57C+6tkV0yFNtsxZ28nYCaiKa
 i+EK6CoaCcgb5QlMspGOQwSDR4q+pLYI4EdC8X0/xXF9QMuYTjTusDpVTKtTQDqhwNc+
 rNyg==
X-Gm-Message-State: AOJu0Yzw3EP9lyWU1qmChKDgce4/oXmZUOUF7OVzk5K0B0cL72j55V2M
 01kQxIUrGjOc9ddPzD9KRDVxK/NnczDbt+nbF7KFlzLZZDEOQ+oX+xmPRmw+zkDBPvn4ksnZ+E3
 MHCGrFkUx0Xz846e+abgReX0DtGlwiGRCtUHSdH2rE819qJN33+UXpS8DvSadfo5pyvGzKxom2g
 r6xXFVXC7MFwaV/Ot85E7e35eEvrUsHNs=
X-Received: by 2002:a17:903:192:b0:20c:d428:adf4 with SMTP id
 d9443c01a7336-20cd428ba2dmr142799845ad.38.1729015815271; 
 Tue, 15 Oct 2024 11:10:15 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGB+ucSBRriZ/4mVSKbBAKZ+P4OElF6lkq5CFpXAttWFShsHEhWMwHDMM7rrdHa67AxkCFA1w==
X-Received: by 2002:a17:903:192:b0:20c:d428:adf4 with SMTP id
 d9443c01a7336-20cd428ba2dmr142799465ad.38.1729015814728; 
 Tue, 15 Oct 2024 11:10:14 -0700 (PDT)
Received: from node-1w7jr9phw43pxald4nn631gez.ipv6.telus.net
 ([2001:569:5047:5b00:18cf:83e:e5b7:f45b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20d17f87ccasm14830685ad.62.2024.10.15.11.10.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Oct 2024 11:10:13 -0700 (PDT)
Message-ID: <e52dbe387d03213c16bcdbf98d8c823d2b2e024d.camel@redhat.com>
Subject: [PATCH] Re-order grub_serial_find to fix default to com0 on some
 platforms
From: Adam Williamson <awilliam@redhat.com>
To: grub-devel@gnu.org
Cc: benh@kernel.crashing.org, nfrayer@redhat.com
Date: Tue, 15 Oct 2024 11:10:13 -0700
User-Agent: Evolution 3.54.0 (3.54.0-1.fc41)
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=awilliam@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.063,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Oct 2024 16:02:11 -0400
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

Tk9URSwgTk9UIFBBUlQgT0YgQ09NTUlUIE1FU1NBR0U6IEkgYW0gbm90IGF0IGFsbCB1c2VkIHRv
IHRoZSBlbWFpbC0KYmFzZWQgd29ya2Zsb3csIEkgZG9uJ3QgdHlwaWNhbGx5IGNvbnRyaWJ1dGUg
dG8gcHJvamVjdHMgdGhhdCB1c2UgaXQsIEkKYW0gdXNlZCB0byBwdWxsIHJlcXVlc3RzLiBJIGRv
bid0IGhhdmUgdGhlIGdpdCBlbWFpbCBzdHVmZiBzZXQgdXAgYXQKYWxsLiBUaGlzIGVtYWlsIGlz
IG1hbnVhbGx5IHByb2R1Y2VkIGJ5IGNvcHkvcGFzdGluZyB0aGUgJ2dpdCBzaG93JwpvdXRwdXQu
IFNvcnJ5IGlmIHRoaXMgY2F1c2VzIGFueSBwcm9ibGVtcy4gSSdtIGFsc28gbm90IHN1YnNjcmli
ZWQgdG8KdGhpcyBsaXN0LCBzbyBwbGVhc2UgQ0MgbWUgb24gYW55IHJlcGxpZXMuIEkgbm90aWNl
ZCB0aGlzIGFwcGFyZW50Cmlzc3VlIHdoaWxlIGludmVzdGlnYXRpbmcKaHR0cHM6Ly9idWd6aWxs
YS5yZWRoYXQuY29tL3Nob3dfYnVnLmNnaT9pZD0yMzE3MDQ4IC4gT3JpZ2luYWwgY29tbWl0Cm1l
c3NhZ2UgYW5kIHBhdGNoIGZvbGxvdy4KCjdiMTkyZWM0YyByZWppZ2dlZCB0aGUgc2VyaWFsIHBv
cnQgZGV0ZWN0aW9uIGNvZGUgd2hlbiBubyBwb3J0CmlzIGV4cGxpY2l0bHkgc3BlY2lmaWVkLiBC
ZWZvcmUgN2IxOTJlYzRjIHdlIGRpZApncnViX3NlcmlhbF9maW5kICgiY29tMCIpIGluIHRoaXMg
Y2FzZSwgd2hpY2ggb24gKmFueSogcGxhdGZvcm0Kd291bGQgcmV0dXJuIGEgcG9ydCBjYWxsZWQg
ImNvbTAiIGlmIG9uZSB3YXMgZm91bmQsIG90aGVyd2lzZSBpdApmZWxsIHRocm91Z2ggdG8gdGhl
IGxhdGVyIGJsb2NrcyBhYm91dCBuczgyNTAgYW5kIGllZWUxMjc1Lgo3YjE5MmVjNGMgY2hhbmdl
ZCB0aGlzIHNvIHdlIGRvIGdydWJfc2VyaWFsX2ZpbmQgKCJhdXRvIiksIGFuZAphZGRlZCBhIGJs
b2NrIHRvIGhhbmRsZSB0aGUgImF1dG8iIHN0cmluZyB3aGljaCB0cmllcyB0byBkZXRlY3QKYSBw
b3J0IGZyb20gdGhlIFNQQ1IgYnkgY2FsbGluZyBncnViX25zODI1MF9zcGNyX2luaXQgKCksIHRo
ZW4KZmFsbHMgdGhyb3VnaCB0byBjb20wIGlmIHRoYXQgZG9lc24ndCB3b3JrLgoKSG93ZXZlciwg
dGhhdCBibG9jayB3YXMgcGxhY2VkIG11Y2ggbGF0ZXIgdGhhbiBhIGNhbGwgd2l0aCAiY29tMCIK
d291bGQgYmUgaGFuZGxlZCwgYW5kIHdhcyB3cmFwcGVkIGluIHR3byBpZmRlZnMgdGhhdCBsaW1p
dCBpdHMKc2NvcGUuIFRoaXMgbWVhbnMgdGhhdCB3ZSB3b3VsZCBubyBsb25nZXIgZGVmYXVsdCB0
byBjb20wIHVubGVzcwp0aGUgcmVxdWlyZW1lbnRzIG9mICpib3RoKiBpZmRlZnMgYXJlIG1ldC4K
ClRvIGZpeCB0aGlzLCBtb3ZlIHRoZSBoYW5kbGluZyBvZiAiYXV0byIgdXAgdG8gaGFwcGVuIHJp
Z2h0IGFmdGVyCnRoZSBleGFjdCBwb3J0IG5hbWUgbWF0Y2ggKGFuZCBiZWZvcmUgdGhlIG1pcHMv
eDg2L0VNVS9BUkMgaWZkZWYKa2lja3MgaW4pLCBhbmQgY2hhbmdlIHRoZSBpZmRlZiB0aGF0IGlz
IG1lYW50IHRvIGJsb2NrIHVzZSBvZgpncnViX25zODI1MF9zcGNyX2luaXQgb24gaW5hcHByb3By
aWF0ZSBwbGF0Zm9ybXMgdG8gKm9ubHkqIHdyYXAKdGhlIGNhbGwgdG8gZ3J1Yl9uczgyNTBfc3Bj
cl9pbml0LCBub3QgKmFsc28qIHdyYXAgdGhlIGZhbGxiYWNrCnRvIGNvbTAuCgpTaWduZWQtb2Zm
LWJ5OiBBZGFtIFdpbGxpYW1zb24gPGF3aWxsaWFtQHJlZGhhdC5jb20+CgpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL3Rlcm0vc2VyaWFsLmMgYi9ncnViLWNvcmUvdGVybS9zZXJpYWwuYwppbmRleCA4
MjYwZGNiN2EuLmQ5YjM5ZDVkYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3Rlcm0vc2VyaWFsLmMK
KysrIGIvZ3J1Yi1jb3JlL3Rlcm0vc2VyaWFsLmMKQEAgLTE1NCw2ICsxNTQsMjAgQEAgZ3J1Yl9z
ZXJpYWxfZmluZCAoY29uc3QgY2hhciAqbmFtZSkKICAgICBpZiAoZ3J1Yl9zdHJjbXAgKHBvcnQt
Pm5hbWUsIG5hbWUpID09IDApCiAgICAgICByZXR1cm4gcG9ydDsKIAorICBpZiAoZ3J1Yl9zdHJj
bXAgKG5hbWUsICJhdXRvIikgPT0gMCkKKyAgICB7CisjaWYgKGRlZmluZWQoX19pMzg2X18pIHx8
IGRlZmluZWQoX194ODZfNjRfXykpICYmICFkZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkg
JiYgIWRlZmluZWQoR1JVQl9NQUNISU5FX1FFTVUpCisgICAgICAvKiBMb29rIGZvciBhbiBTUENS
IGlmIGFueS4gKi8KKyAgICAgIHBvcnQgPSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7CisgICAg
ICBpZiAocG9ydCAhPSBOVUxMKQorICAgICAgICByZXR1cm4gcG9ydDsKKyNlbmRpZgorICAgICAg
LyogSWYgbm90LCBkZWZhdWx0IHRvIGNvbTAuKi8KKyAgICAgIEZPUl9TRVJJQUxfUE9SVFMgKHBv
cnQpCisgICAgICAgIGlmIChncnViX3N0cmNtcCAocG9ydC0+bmFtZSwgImNvbTAiKSA9PSAwKQor
ICAgICAgICAgIHJldHVybiBwb3J0OworICAgIH0KKwogI2lmIChkZWZpbmVkKF9fbWlwc19fKSB8
fCBkZWZpbmVkIChfX2kzODZfXykgfHwgZGVmaW5lZCAoX194ODZfNjRfXykpICYmICFkZWZpbmVk
KEdSVUJfTUFDSElORV9FTVUpICYmICFkZWZpbmVkKEdSVUJfTUFDSElORV9BUkMpCiAgIGlmIChn
cnViX3N0cm5jbXAgKG5hbWUsICJwb3J0Iiwgc2l6ZW9mICgicG9ydCIpIC0gMSkgPT0gMAogICAg
ICAgJiYgZ3J1Yl9pc3hkaWdpdCAobmFtZSBbc2l6ZW9mICgicG9ydCIpIC0gMV0pKQpAQCAtMjA5
LDE5ICsyMjMsNiBAQCBncnViX3NlcmlhbF9maW5kIChjb25zdCBjaGFyICpuYW1lKQogICAgICAg
aWYgKHBvcnQgIT0gTlVMTCkKICAgICAgICAgcmV0dXJuIHBvcnQ7CiAgICAgfQotCi0jaWYgKGRl
ZmluZWQoX19pMzg2X18pIHx8IGRlZmluZWQoX194ODZfNjRfXykpICYmICFkZWZpbmVkKEdSVUJf
TUFDSElORV9JRUVFMTI3NSkgJiYgIWRlZmluZWQoR1JVQl9NQUNISU5FX1FFTVUpCi0gIGlmIChn
cnViX3N0cmNtcCAobmFtZSwgImF1dG8iKSA9PSAwKQotICAgIHsKLSAgICAgIC8qIExvb2sgZm9y
IGFuIFNQQ1IgaWYgYW55LiBJZiBub3QsIGRlZmF1bHQgdG8gY29tMC4gKi8KLSAgICAgIHBvcnQg
PSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7Ci0gICAgICBpZiAocG9ydCAhPSBOVUxMKQotICAg
ICAgICByZXR1cm4gcG9ydDsKLSAgICAgIEZPUl9TRVJJQUxfUE9SVFMgKHBvcnQpCi0gICAgICAg
IGlmIChncnViX3N0cmNtcCAocG9ydC0+bmFtZSwgImNvbTAiKSA9PSAwKQotICAgICAgICAgIHJl
dHVybiBwb3J0OwotICAgIH0KLSNlbmRpZgogI2VuZGlmCiAKICNpZmRlZiBHUlVCX01BQ0hJTkVf
SUVFRTEyNzUKCgotLSAKQWRhbSBXaWxsaWFtc29uIChoZS9oaW0vaGlzKQpGZWRvcmEgUUEKRmVk
b3JhIENoYXQ6IEBhZGFtd2lsbDpmZWRvcmEuaW0gfCBNYXN0b2RvbjogQGFkYW13QGZvc3N0b2Rv
bi5vcmcKaHR0cHM6Ly93d3cuaGFwcHlhc3Nhc3Npbi5uZXQKCgoKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
