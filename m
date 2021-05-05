Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1leHaq-0006Co-BG
	for mharc-grub-devel@gnu.org; Wed, 05 May 2021 09:29:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56558)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w.proxy.m@gmail.com>)
 id 1leE4s-0000XV-HW
 for grub-devel@gnu.org; Wed, 05 May 2021 05:44:22 -0400
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d]:46597)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w.proxy.m@gmail.com>)
 id 1leE4q-0001E3-Ik
 for grub-devel@gnu.org; Wed, 05 May 2021 05:44:22 -0400
Received: by mail-pj1-x102d.google.com with SMTP id
 fa21-20020a17090af0d5b0290157eb6b590fso526720pjb.5
 for <grub-devel@gnu.org>; Wed, 05 May 2021 02:44:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:reply-to:from:date:message-id
 :subject:to; bh=gkfkOaHGdxSsuFKT4JUnD75jnW6aU+fHTYjKFWVALCg=;
 b=Myo3MiO5aBSwRQ/qR2smerf/AztUKrXt/AGEvQHxqAfujMEGc3zRC+KIg7Iy+EDOGt
 NclsB6ppvOZ6tjCyKuP/z4umNVOfqrWsOiPcoH8O9crBJ3DFKdKE9/eya+vt0YBiPvtT
 Z4b5i3tWsazqKiCQKDS1HjoN1cvue0I3JSKkFk7mYCPHmyXgSejFxi/t5KMH7NHoaJAz
 lTNhjFgmzumKyspZKB3uVSj59qz/4KxuZeByjLjgFfLZpxyEy+FfyNchMm9NpwZhhEf7
 6864SN7XAEbnAqqGnw1lmI+irbLLJXPBhrthwEPJYsH8/2/tVIlfxCq/aPyu8qY10/4J
 LcGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:reply-to
 :from:date:message-id:subject:to;
 bh=gkfkOaHGdxSsuFKT4JUnD75jnW6aU+fHTYjKFWVALCg=;
 b=tUXmPM+W1CisCXHQOY2+t57PZWlO+Y0Q0mD+OkWCfJYzyOTE9QKudbBIKQ8Czt5HDi
 Pt0ke89kfLGb+6boWgbt8HN7qCTV3zcYSxpEnY1ghBJqROePZh6Gc/I8yY0GSuBS+G6a
 mXA/8mMMAgoHsohSS/xJWdeyj2F2pZ7+D/d8AyLnF8SfkYBxbyDI1HC5lolqJf0M2iS2
 GyxrE/qhBEqtpxVvfKPZNh1XmuYd/G/hqgXu9E3o/yuFVrHsRDDaHLgpaj+BOKm8quoT
 gTuI8oGB/LiyhkuJhNbH3EWW1cEL7Jdz35CtMl3T1i+TOhMUgEZuf+DZl4nU6px9wcfA
 z+Rg==
X-Gm-Message-State: AOAM531bdiFCGBIHlLJNp03MrocNxnY47qd0E8NZQxfOfBdqsDe+2QNV
 PLktfxrkG2cPfxf8P+Qs5xneZ6o5UNQCqRlPulgnLXBlsNI=
X-Google-Smtp-Source: ABdhPJwV3fEku2P9sXGemFOQbdfPW/wXZD2nO6m3YBCyMV964jb6g1e6Hv1IZrLUXqGW95NgHG4336t6jjyub2bqOc0=
X-Received: by 2002:a17:90a:4298:: with SMTP id
 p24mr10371011pjg.144.1620207858598; 
 Wed, 05 May 2021 02:44:18 -0700 (PDT)
MIME-Version: 1.0
References: <CANTg=Qj3vMern005jEMmUs2dWvi0oJ9Y3aoS4ocsrD91KoXW5Q@mail.gmail.com>
 <CANTg=QgWdsyQJqA43txuS_wsrYcJt0UVQsfS-d_1Q59oKkWL9w@mail.gmail.com>
In-Reply-To: <CANTg=QgWdsyQJqA43txuS_wsrYcJt0UVQsfS-d_1Q59oKkWL9w@mail.gmail.com>
Reply-To: w.proxy.m@gmail.com
From: "Mikhail B. WproxyM" <w.proxy.m@gmail.com>
Date: Wed, 5 May 2021 12:44:07 +0300
Message-ID: <CANTg=QhoFGK-0BGzyLAh_Ev+=HypGy_xWsepKEX+mSgSZsYonw@mail.gmail.com>
Subject: boot/grub2: grub-core-build-fixes-for-i386 (grub-2.04 +
 binutils-2.35.2 + pseudo-op .code64)
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="000000000000dfdbf005c19209d2"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=w.proxy.m@gmail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 05 May 2021 09:29:33 -0400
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
X-List-Received-Date: Wed, 05 May 2021 09:44:22 -0000

--000000000000dfdbf005c19209d2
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

--000000000000dfdbf005c19209d2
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
--000000000000dfdbf005c19209d2--

