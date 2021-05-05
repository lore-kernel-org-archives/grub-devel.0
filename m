Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1leHap-0006Av-1C
	for mharc-grub-devel@gnu.org; Wed, 05 May 2021 09:29:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55480)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w.proxy.m@gmail.com>)
 id 1leE0p-000899-3Q
 for grub-devel@gnu.org; Wed, 05 May 2021 05:40:11 -0400
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a]:53123)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w.proxy.m@gmail.com>)
 id 1leE0l-0006tw-1t
 for grub-devel@gnu.org; Wed, 05 May 2021 05:40:10 -0400
Received: by mail-pj1-x102a.google.com with SMTP id ge1so507891pjb.2
 for <grub-devel@gnu.org>; Wed, 05 May 2021 02:40:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:reply-to:from:date:message-id
 :subject:to; bh=EKyeyIOjVcSYTykgngjjhznxHZbSLRdLihhF2BjOhUA=;
 b=jcMTeEECuFaT1sMOd5jMocx+gcuPwbWAQVPNfP0X+Tp62G8EDUHda5DlqWFt1MQj3F
 4975cyNLs/GgAhscMzGddaNYDsJq5VHDqj0QkM73QiRn0LorGc+Hkrcjv56MbFZnyiJU
 dpgV6XvYfPu65vCerLzy/hGm52k96GdlEmWrFoA/isVOGIZsp3/6lZxWzw6d1EJLxzLQ
 h3mz/OEePQBoyzluyZfXqU04BPP+SDaF84x6iIq4FD/r4RtxsAE6Hhu9vX+eTUETEYcR
 Cuao/TXXX3kYqCBJyMaxYuF0dldNHgTBiYLK5Emo4WR5eVf6xlu/u+Net0mR+5+BYCWF
 /z4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:reply-to
 :from:date:message-id:subject:to;
 bh=EKyeyIOjVcSYTykgngjjhznxHZbSLRdLihhF2BjOhUA=;
 b=rvxPwodT1avPdeFSW3ww4nmmGEO8VQlWjsrfD0Wq1+0y4ugXxneDEjZRkaVQlTrygR
 dl03JvMdWRrcv9/FxLPHgxxoJtikAiVQDaT+xx3NvMLzwthOGriRdc1WspAW6PBM7B3Y
 yQsXQ5mtBOByKY3zRIfNJec+U8tkAtIntZSrARpN/lk3UQoz8p8IYlurmY8kYn6u4E8H
 /Gdbsmpwc57806gXeTxKrjvDeANoAwkYuGojeBJlBwrYx2stemNaaTqUYOTMmQcO6dUH
 xAypRL+qmch5EHCgWNsvJj535nHQ/bbdmEgH+qBwNDH7MSrQjhW2ZwpjeMV5PVGNOY+M
 1l6Q==
X-Gm-Message-State: AOAM533hJ7QXwftWVmQLDGi1LGCA+g/X7zAh7pGUyMsJQKNbvPbkF1F2
 hJJWv4tkyZkuVOiQQjv1pHhb9/uk9R3vTfPtzretAKOBmm0=
X-Google-Smtp-Source: ABdhPJzVZNh6a6AS1BMwFMx4AMJ2nPzmxZ5V8uK/xe/jLpr4/1bcUUyOl9Prpc50wsRPPtkC7WBIWZuddy+zeTGTvS0=
X-Received: by 2002:a17:90a:4298:: with SMTP id
 p24mr10354309pjg.144.1620207604554; 
 Wed, 05 May 2021 02:40:04 -0700 (PDT)
MIME-Version: 1.0
References: <CANTg=Qj3vMern005jEMmUs2dWvi0oJ9Y3aoS4ocsrD91KoXW5Q@mail.gmail.com>
In-Reply-To: <CANTg=Qj3vMern005jEMmUs2dWvi0oJ9Y3aoS4ocsrD91KoXW5Q@mail.gmail.com>
Reply-To: w.proxy.m@gmail.com
From: "Mikhail B. WproxyM" <w.proxy.m@gmail.com>
Date: Wed, 5 May 2021 12:39:53 +0300
Message-ID: <CANTg=QgWdsyQJqA43txuS_wsrYcJt0UVQsfS-d_1Q59oKkWL9w@mail.gmail.com>
Subject: Fwd: boot/grub2: grub-core-build-fixes-for-i386 (grub-2.04 +
 binutils-2.35.2 + pseudo-op .code64)
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="000000000000bb6ec005c191fa79"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=w.proxy.m@gmail.com; helo=mail-pj1-x102a.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_05=-0.5, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 05 May 2021 09:29:32 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 May 2021 09:40:11 -0000

--000000000000bb6ec005c191fa79
Content-Type: text/plain; charset="UTF-8"

We are using binutils-2.35.2+ (later then 2.29.1), grub-2.04,
cross-compiling on recent buildroot under i386/i686 and getting error:

> lib/i386/relocator64.S:66: Error: unknown pseudo-op: `.code64'

So, the working patch is attached. Please add it to grub2.

Sources:
1) https://debbugs.gnu.org/cgi/bugreport.cgi?bug=41982 (Jul 2020)
2) http://archive.linuxfromscratch.org/mail-archives/lfs-support/2018-January/051723.html

--
Best regards

--000000000000bb6ec005c191fa79
Content-Type: application/x-patch; 
	name="0150-grub-core-build-fixes-for-i386.patch"
Content-Disposition: attachment; 
	filename="0150-grub-core-build-fixes-for-i386.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_knptzl9r0>
X-Attachment-Id: f_knptzl9r0

RnJvbSAyNzA2Njc1NDAxNDZmOGVmOWVhN2E0NDI1OGE3MWIzODM3YTdhZjRhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiAiSmFuIChqYW5uZWtlKSBOaWV1d2VuaHVpemVuIiA8amFubmVr
ZUBnbnUub3JnPgpEYXRlOiBTdW4sIDIxIEp1biAyMDIwIDE1OjEwOjQwICswMjAwClN1YmplY3Q6
IFtQQVRDSF0gZ3J1Yi1jb3JlOiBCdWlsZCBmaXhlcyBmb3IgaTM4NgoKKiBncnViLWNvcmUvbGli
L2kzODYvcmVsb2NhdG9yNjQuUzogQXZvaWQgeDg2XzY0IGluc3RydWN0aW9ucyBvbiBpMzg2Lgot
LS0KIGdydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3I2NC5TIHwgMjYgKysrKysrKysrKysrKysr
KysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAyNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9jYXRvcjY0LlMgYi9ncnVi
LWNvcmUvbGliL2kzODYvcmVsb2NhdG9yNjQuUwppbmRleCAxNDhmMzhhZGIuLjQ1ZmVkOTQ0NCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9jYXRvcjY0LlMKKysrIGIvZ3J1Yi1j
b3JlL2xpYi9pMzg2L3JlbG9jYXRvcjY0LlMKQEAgLTYzLDcgKzYzLDkgQEAgVkFSSUFCTEUoZ3J1
Yl9yZWxvY2F0b3I2NF9jcjMpCiAJbW92cQklcmF4LCAlY3IzCiAjZW5kaWYKIAorI2lmZGVmIF9f
eDg2XzY0X18KIAkuY29kZTY0CisjZW5kaWYKIAogCS8qIG1vdiBpbW02NCwgJXJheCAqLwogCS5i
eXRlIAkweDQ4CkBAIC03MSw3ICs3MywxNCBAQCBWQVJJQUJMRShncnViX3JlbG9jYXRvcjY0X2Ny
MykKIFZBUklBQkxFKGdydWJfcmVsb2NhdG9yNjRfcnNwKQogCS5xdWFkCTAKIAorI2lmbmRlZiBf
X3g4Nl82NF9fCisJLyogbW92cQklcmF4LCAlcnNwICovCisJLmJ5dGUgCTB4NDgKKwkuYnl0ZQkw
eDg5CisJLmJ5dGUJMHhjNAorI2Vsc2UKIAltb3ZxCSVyYXgsICVyc3AKKyNlbmRpZgogCiAjaWZk
ZWYgR1JVQl9NQUNISU5FX0VGSQogCWptcAlMT0NBTChza2lwX2VmaV9zdGFja19hbGlnbikKQEAg
LTk1LDggKzEwNCwxNSBAQCBMT0NBTChza2lwX2VmaV9zdGFja19hbGlnbik6CiBWQVJJQUJMRShn
cnViX3JlbG9jYXRvcjY0X3JzaSkKIAkucXVhZAkwCiAKKyNpZm5kZWYJX194ODZfNjRfXworCS8q
IG1vdnEJJXJheCwgJXJzaSAqLworCS5ieXRlIAkweDQ4CisJLmJ5dGUJMHg4OQorCS5ieXRlIAkw
eGM2CisjZWxzZQogCW1vdnEJJXJheCwgJXJzaQotCQorI2VuZGlmCisKIAkvKiBtb3YgaW1tNjQs
ICVyYXggKi8KIAkuYnl0ZSAJMHg0OAogCS5ieXRlCTB4YjgKQEAgLTEyOCw2ICsxNDQsMTQgQEAg
VkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3I2NF9yZHgpCiAjaWZkZWYgX19BUFBMRV9fCiAJLmJ5dGUg
MHhmZiwgMHgyNQogCS5xdWFkIDAKKyNlbGlmICFkZWZpbmVkIChfX3g4Nl82NF9fKQorCS8qIGpt
cCAqTE9DQUwoanVtcF9hZGRyKSAoJXJpcCkgKi8KKwkuYnl0ZSAweGZmCisgICAgICAgIC5ieXRl
IDB4MjUKKwkuYnl0ZSAwCisJLmJ5dGUgMAorCS5ieXRlIDAKKwkuYnl0ZSAwCiAjZWxzZQogCWpt
cCAqTE9DQUwoanVtcF9hZGRyKSAoJXJpcCkKICNlbmRpZgotLSAKSmFuIE5pZXV3ZW5odWl6ZW4g
PGphbm5la2VAZ251Lm9yZz4gfCBHTlUgTGlseVBvbmQgaHR0cDovL2xpbHlwb25kLm9yZwpGcmVl
bGFuY2UgSVQgaHR0cDovL0pveW9mU291cmNlLmNvbSB8IEF2YXRhcsKuIGh0dHA6Ly9BdmF0YXJB
Y2FkZW15LmNvbQoK
--000000000000bb6ec005c191fa79--

