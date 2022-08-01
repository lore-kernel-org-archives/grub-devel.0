Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIe9J-0000JJ-LY
	for mharc-grub-devel@gnu.org; Mon, 01 Aug 2022 18:44:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43916)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIe9I-0000J6-9j
 for grub-devel@gnu.org; Mon, 01 Aug 2022 18:44:32 -0400
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733]:37516)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIe9C-0000jt-VT
 for grub-devel@gnu.org; Mon, 01 Aug 2022 18:44:32 -0400
Received: by mail-qk1-x733.google.com with SMTP id c24so9501618qkm.4
 for <grub-devel@gnu.org>; Mon, 01 Aug 2022 15:44:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=r77YhWYXFtucdYKsRES15mCD5dofXzQ9ROD6OPZOo10=;
 b=uaVEfAv8z/2b6ny2DTTuxLsTXb2zRFZ/4EiE5qUfIb7ioWDRetqBMSZevAlinu+ks9
 HozFVkK408aZBncLBqNa2MOiU7iTCVpnNs9OabXpiCRLorO8uPROk8gHsIB2L5hrV2N9
 K0uU8yl4SJauLM/ys6eF/1cMA5okKnzKsYKYbvrVO0KLc7awYgM2CWVL6P4LMoaDA+wc
 BWOnZ5MuMf/Ym5cB0AvC+hCHC4H2HXGVb0lMoRTXymRZyktHXJ0MQI5M4PgohF1eJWWs
 BThnr7D8RcSSssYZU7lyFlJvxOlw4qQZcZmcPVud28aJKhbvFemuAKSoOcZ9xq7Ojutn
 Kp8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=r77YhWYXFtucdYKsRES15mCD5dofXzQ9ROD6OPZOo10=;
 b=U8Tb8HGIwZrdOiqypsQqSupsMXQfWMX65h0UWkn0aVm88ZTb6VfQWDoIXEQNRCtgYX
 8o0BSkk5dVeQsirF5cqad3aPE/1dFh2gYBBB8/2B3oFt31H2J7+9U09/q4T9bZ2g+Juv
 5yRQWWDZBNBFKntogmKyJxuREGQsjg+FjtkglWoL/qI4MZdpPfZanc1jlM9QkWmJIJlO
 TGmWEavQG5V/jXnaWD9Fm/MJkFKkTBLJj4hxuEW1f+PvAH75jUHa1s10Zs9h8UTgYZzz
 yAn8TYMgzR60n+0W9VfmXMMe9gAYZ19W+r+Hk3n4iTeAQtd2Fc6FxRIweTkJtclh+8e9
 LHCQ==
X-Gm-Message-State: AJIora8ySzRW/MWhgfsEacWZtmMog8YPd1Fa7SD/fIW3JW9rlxyAOuRL
 ta6F9rItWFIYz8meNvZQc/KNbA==
X-Google-Smtp-Source: AGRyM1stH2J/oGfnWeRjjFBhy9ytAEBh3PRDYRIGwNkR3WCN0gVUvt5psxrhJXZXjs4FroiW9mg7xg==
X-Received: by 2002:a05:620a:d8c:b0:6a7:91a4:2669 with SMTP id
 q12-20020a05620a0d8c00b006a791a42669mr13699422qkl.269.1659393865669; 
 Mon, 01 Aug 2022 15:44:25 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 l22-20020a37f916000000b006b5e3ca6400sm1120450qkj.103.2022.08.01.15.44.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Aug 2022 15:44:25 -0700 (PDT)
Date: Mon, 1 Aug 2022 17:44:21 -0500
From: Glenn Washburn <development@efficientek.com>
To: =?UTF-8?B?5q2m5qCh55Sw?= <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, git@xen0n.name,
 daniel.kiper@oracle.com
Subject: Re: [PATCH v5 0/9] Add support for LoongArch
Message-ID: <20220801174421.12ff9315@crass-HP-ZBook-15-G2>
In-Reply-To: <1ebfcc31.b1f2.1824dd812d4.Coremail.wuxiaotian@loongson.cn>
References: <20220729071201.26223-1-wuxiaotian@loongson.cn>
 <20220730002121.332b7ff3@crass-HP-ZBook-15-G2>
 <1ebfcc31.b1f2.1824dd812d4.Coremail.wuxiaotian@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 01 Aug 2022 22:44:32 -0000

On Sat, 30 Jul 2022 14:43:02 +0800 (GMT+08:00)
=E6=AD=A6=E6=A0=A1=E7=94=B0 <wuxiaotian@loongson.cn> wrote:

> Thanks for your reply.
>=20
> &gt; Thanks for doing this testing. What are the values passed for the
> &gt; configure options --build, --host, and --target?
>=20
> I compiled it on my local machine, using the Archlinux 2022.03 LoongArch
> version, the iso and repository are here: https://mirrors.wsyu.edu.cn/loo=
ngarch/2022.03/

Ok, so to be clear, build, host, and target are all loongarch
arctitecture, correct?

>=20
> &gt; Also, would you be able to run these tests again on a system with as
> &gt; many of the make check test prerequisites installed? They are listed=
 in
> &gt; the INSTALL file in the repository root. This would allow the testing
> &gt; of various GRUB filesystem code which is not happening now (the reas=
on
> &gt; many tests fail with ERROR).
>=20
> I will check the dependencies required by grub-fs-tester, thanks.
>=20
> &gt; There are two actual failure in the provided log. One is the functio=
nal
> &gt; test, which are not expected to be working. The other is the partmap
> &gt; test, which should be working. Its not clear exactly which sub-test =
of
> &gt; the partmap test is failing (due to output not being very verbose). =
If
> &gt; you add 'set -x' to the top of partmap_test and rerun the tests, I c=
an
> &gt; get a clearer picture of what's going on.
> &gt;=20
> &gt; Glenn
> &gt;=20
>=20
> The details of this partmap_test are as follows:
>=20
> + echo 'Checking MSDOS partition types...'
> Checking MSDOS partition types...
> + create_disk_image /tmp/tmp.N6QvM6XPXY 64
> + name=3D/tmp/tmp.N6QvM6XPXY
> + size=3D64
> + rm -f /tmp/tmp.N6QvM6XPXY
> + dd if=3D/dev/zero of=3D/tmp/tmp.N6QvM6XPXY bs=3D512 count=3D1 seek=3D13=
1071 status=3Dnoxfer
> =E8=AE=B0=E5=BD=95=E4=BA=861+0 =E7=9A=84=E8=AF=BB=E5=85=A5
> =E8=AE=B0=E5=BD=95=E4=BA=861+0 =E7=9A=84=E5=86=99=E5=87=BA
> + parted -a none -s /tmp/tmp.N6QvM6XPXY mklabel msdos
> + list_parts part_msdos /tmp/tmp.N6QvM6XPXY /tmp/tmp.dOULt2UJMN
> + mod=3Dpart_msdos
> + shift
> + imgfile=3D/tmp/tmp.N6QvM6XPXY
> + shift
> + outfile=3D/tmp/tmp.dOULt2UJMN
> + shift
> + ./grub-shell --disk=3D/tmp/tmp.N6QvM6XPXY --modules=3Dpart_msdos
> + echo ls
> WARNING: Image format was not specified for '/tmp/tmp.N6QvM6XPXY' and pro=
bing guessed raw.
>          Automatically detecting the format is dangerous for raw images, =
write operations on block 0 will be restricted.
>          Specify the 'raw' format explicitly to remove the restrictions.
> WARNING: Image format was not specified for '/tmp/tmp.mQzmZs2ROc' and pro=
bing guessed raw.
>          Automatically detecting the format is dangerous for raw images, =
write operations on block 0 will be restricted.
>          Specify the 'raw' format explicitly to remove the restrictions.
> + cat /tmp/tmp.dOULt2UJMN
> + tr -d '\n\r'
> (hd0) (hd1) (hd1,gpt3) (hd1,gpt2,msdos1) (hd1,gpt2) (hd1,gpt1) + echo
>=20
> + check_output /tmp/tmp.dOULt2UJMN hd2
> + outfile=3D/tmp/tmp.dOULt2UJMN
> + shift
> + for dsk in $@
> + grep '(hd2)' /tmp/tmp.dOULt2UJMN
> ++ cat /tmp/tmp.dOULt2UJMN
> + echo '(hd2): disk/partiton not found in: (hd0) (hd1) (hd1,gpt3) (hd1,gp=
t2,msdos1) (hd1,gpt2) (hd1,gpt1) '
> (hd2): disk/partiton not found in: (hd0) (hd1) (hd1,gpt3) (hd1,gpt2,msdos=
1) (hd1,gpt2) (hd1,gpt1)=20
> + exit 1
> FAIL partmap_test (exit status: 1)
>=20
> It looks like it can't find '(hd2)' in the output.

Ok, I believe my comments on patch #9 will successfully address this.

What is odd here is that the image file /tmp/tmp.N6QvM6XPXY appears to
be reused from a prior test run because at this point is should not
have gpt partitions, just an MSDOS header with no partitions. So
something seems off here.

Glenn

>=20
> ------------------------------
> Best Regards
> Xiaotian Wu
>=20
>=20
> =E6=9C=AC=E9=82=AE=E4=BB=B6=E5=8F=8A=E5=85=B6=E9=99=84=E4=BB=B6=E5=90=AB=
=E6=9C=89=E9=BE=99=E8=8A=AF=E4=B8=AD=E7=A7=91=E7=9A=84=E5=95=86=E4=B8=9A=E7=
=A7=98=E5=AF=86=E4=BF=A1=E6=81=AF=EF=BC=8C=E4=BB=85=E9=99=90=E4=BA=8E=E5=8F=
=91=E9=80=81=E7=BB=99=E4=B8=8A=E9=9D=A2=E5=9C=B0=E5=9D=80=E4=B8=AD=E5=88=97=
=E5=87=BA=E7=9A=84=E4=B8=AA=E4=BA=BA=E6=88=96=E7=BE=A4=E7=BB=84=E3=80=82=E7=
=A6=81=E6=AD=A2=E4=BB=BB=E4=BD=95=E5=85=B6=E4=BB=96=E4=BA=BA=E4=BB=A5=E4=BB=
=BB=E4=BD=95=E5=BD=A2=E5=BC=8F=E4=BD=BF=E7=94=A8=EF=BC=88=E5=8C=85=E6=8B=AC=
=E4=BD=86=E4=B8=8D=E9=99=90=E4=BA=8E=E5=85=A8=E9=83=A8=E6=88=96=E9=83=A8=E5=
=88=86=E5=9C=B0=E6=B3=84=E9=9C=B2=E3=80=81=E5=A4=8D=E5=88=B6=E6=88=96=E6=95=
=A3=E5=8F=91=EF=BC=89=E6=9C=AC=E9=82=AE=E4=BB=B6=E5=8F=8A=E5=85=B6=E9=99=84=
=E4=BB=B6=E4=B8=AD=E7=9A=84=E4=BF=A1=E6=81=AF=E3=80=82=E5=A6=82=E6=9E=9C=E6=
=82=A8=E9=94=99=E6=94=B6=E6=9C=AC=E9=82=AE=E4=BB=B6=EF=BC=8C=E8=AF=B7=E6=82=
=A8=E7=AB=8B=E5=8D=B3=E7=94=B5=E8=AF=9D=E6=88=96=E9=82=AE=E4=BB=B6=E9=80=9A=
=E7=9F=A5=E5=8F=91=E4=BB=B6=E4=BA=BA=E5=B9=B6=E5=88=A0=E9=99=A4=E6=9C=AC=E9=
=82=AE=E4=BB=B6=E3=80=82=20
> This email and its attachments contain confidential information from Loon=
gson Technology , which is intended only for the person or entity whose add=
ress is listed above. Any use of the information contained herein in any wa=
y (including, but not limited to, total or partial disclosure, reproduction=
 or dissemination) by persons other than the intended recipient(s) is prohi=
bited. If you receive this email in error, please notify the sender by phon=
e or email immediately and delete it.=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

