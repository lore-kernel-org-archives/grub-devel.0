Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSiXh-0004EH-31
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2023 12:59:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSiXf-0004Dy-NA
 for grub-devel@gnu.org; Thu, 16 Feb 2023 12:59:35 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSiXd-0004pz-Ca
 for grub-devel@gnu.org; Thu, 16 Feb 2023 12:59:35 -0500
Received: by mail-qt1-x831.google.com with SMTP id m12so3059404qth.4
 for <grub-devel@gnu.org>; Thu, 16 Feb 2023 09:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Pn8VCqbuObn3bodGb7+sSiOdXVQ6/0gY5boSO+l0VOM=;
 b=4pRJSp054gMsWGVgJ33DOvdH4W1ESyDhsX89s0mLYhvMfq9K/LP9EFcoQbIzQINFqP
 FqCKvFL7Ow8ZaSWDTo/l+KNSvI18RAyX6v2YMEb9lL5Ievz48tJK1qBFwtPDtgdpJ9ze
 rZY8rMYKhA0T3AFwMh5+F8aP6dYwe+3s4HBZM5OK7YyFA1W4Sloa9JUzEa6JfMtnX7KH
 bVEIRPdOXIe//vCXGvRsU7BWYtotCUHcPVncOaoMfF/x4BotgXJiONBJtD+sh81j1Six
 OtIMFTC0EDZcfZ21GU+u0DF35/yqFE1KddsN+HuUa7i1xujzb+ztTs0CLt5ExRdZSbQe
 zOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Pn8VCqbuObn3bodGb7+sSiOdXVQ6/0gY5boSO+l0VOM=;
 b=HoR3tp8NoydmfN1tLD7gpVhs+xaKTYL6pmXmuceB30tKEnjHd1fLJ6R8hXIi1Q94Z6
 cMeG1fuigxJiNHtoMM+4WHvBbYXI03VpX3aUnjM4m/TG2kVAAFohzpw1exsUbYWOmpuc
 +ufw1ea9maOplPQz9zf6IQvMpRH3BH2Yc+dQ717/xaAHWQtMJce3rEDBtrqubw7rHyC0
 yQgPC3i1cD7144tF7bNdLzyz3MnzOOu1PA+63bPFt/Gq27YUU5nY74QfFNmoqxm8CLhr
 crqP1susoY4Jw7ukue/aSV+ZgI0JU+7q+cIRH5yJcbeOIKNhLleM2x8S75tOMJU5oFKV
 oRWw==
X-Gm-Message-State: AO0yUKX93QWDeQ60hr0nYPemTd/zfYshk36Vsq2GWzqSHNjdTUcaKayw
 dR+GfB7/BGBZkQG0Wpz/BtnjKw==
X-Google-Smtp-Source: AK7set9Kjff+i31tlSRzl80E5TjyFA83pAJ9muzTXiM5ZpRETDYw6jjtP5YuIMhPhivkPJnBEnPahw==
X-Received: by 2002:ac8:5808:0:b0:3bd:14c:c39b with SMTP id
 g8-20020ac85808000000b003bd014cc39bmr10267645qtg.25.1676570370555; 
 Thu, 16 Feb 2023 09:59:30 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 d4-20020ac86144000000b003b2ea9b76d0sm1641275qtm.34.2023.02.16.09.59.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Feb 2023 09:59:30 -0800 (PST)
Date: Thu, 16 Feb 2023 11:59:20 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH v3] tests: Add pathological iso9660 filesystem tests
Message-ID: <20230216115920.224b16cc@crass-HP-ZBook-15-G2>
In-Reply-To: <16986390804658560051@scdbackup.webframe.org>
References: <20230216070437.2142161-1-development@efficientek.com>
 <16986390804658560051@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 16 Feb 2023 17:59:35 -0000

On Thu, 16 Feb 2023 13:20:30 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> On Thu, 16 Feb 2023 01:04:37 -0600, Glenn Washburn
> <development@efficientek.com> wrote:
> > These are not added to grub-fs-tester because they are not
> > generated and none of the filesystem tests are run on these isos.
> > The test is to run the command "ls /" on the iso, and a failure is
> > determined if the command times out, has non-zero return value or
> > has any output.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > Interdiff against v2:
> >   diff --git a/tests/iso9660_test.in b/tests/iso9660_test.in
> >   index 0ec28bd066..44bc08c6df 100644
> >   --- a/tests/iso9660_test.in
> >   +++ b/tests/iso9660_test.in
> >   @@ -14,12 +14,17 @@ fi
> >    "@builddir@/grub-fs-tester" rockridge_1999
> >    "@builddir@/grub-fs-tester" rockridge_joliet_1999
> >
> >   +echo "Testing for proper recognition of CE loops ... "
> >    for fs in iso9660_ce_loop iso9660_ce_loop2; do
> >      tempdir=`mktemp -d "${TMPDIR:-/tmp}/${0##*/}.$(date
> > '+%Y%m%d%H%M%S%N').${fs}.XXX"` || { echo "Failed to make temporary
> > directory"; exit 99; }
> >   -  gunzip <"$srcdir"/tests/${fs}.iso.gz >"${tempdir}/${fs}.iso"
> >   +  gunzip <"$srcdir"/tests/${fs}.iso.gz >"${tempdir}/${fs}.iso"
> > || exit 99 output=$(LC_ALL=C timeout -s KILL "60" \
> >        "@builddir@/grub-fstest" "${tempdir}/${fs}.iso" ls / ) ||
> > ret=$? rm -rf "$tempdir"
> >   -  test "${ret:-0}" -eq 0 -a -z "$output"
> >   +  if [ "${ret:-0}" -ne 0 -o -n "$output" ]; then
> >   +    echo "FAIL ($fs)"
> >   +    exit 1
> >   +  fi
> >    done
> >   +echo "PASS"
> >
> >  tests/iso9660_ce_loop.iso.gz  | Bin 0 -> 897 bytes
> >  tests/iso9660_ce_loop2.iso.gz | Bin 0 -> 904 bytes
> >  tests/iso9660_test.in         |  17 ++++++++++++++++-
> >  3 files changed, 16 insertions(+), 1 deletion(-)
> >  create mode 100644 tests/iso9660_ce_loop.iso.gz
> >  create mode 100644 tests/iso9660_ce_loop2.iso.gz
> >
> > diff --git a/tests/iso9660_ce_loop.iso.gz
> > b/tests/iso9660_ce_loop.iso.gz new file mode 100644
> > index
> > 0000000000000000000000000000000000000000..9c53c569b8e5c2441273d49f4c8e13e4b3303c24
> > GIT binary patch literal 897
> > zcmb2|=3ofBusfN7`Rxt={M#uq3<<mEx`p{35L_s?rt`5_&ho@gi=FE>N2(O2EDtVk
> > zV!mF;l$o*IlVjfrJNEhM(>tw&wEQkz$h$g?`Kr;{^NWwz@Be?_yzkL<P9_HYK;caP
> > zBMZ*vjOI-%PkDY@P!aue*Zzaq4`m;3TYuF0MM=}%&};V&Ru<M5?hszGIz*~OY@x6X
> > zcYbM}Jd5?~Z?n_>ZnR$cYS&()@00TO-|oL;;k(=OmM{C=iVM<ee|KNpVUu&3zyI~i
> > zRp+eIuf%xF7tgP@mEZA=`Q1@Zn;v%0TmFwNc1#i6|FFnSBBxq3=X&U$oWoNsY<K@>
> > z#_wqSvIkrf>qL%wO1MZ*@eTFc#D4Vlsq24hKSos?-|;s4BcIjWg#4*n%M0S}#LK*6
> > zd8sv(ZLaGJmh*?A=iX*Ncy8C<Ws&u7{8sJCTYqNnlH2dUEjIDHoHwcLvZJ}&mp0G;
> > zc_w=Nw?7?zT(xV}=5vy!;+LKuy&ZR+ecj)N>Ovv@$BvV}UAExUOFfdmV~!x(?Ksxk
> > zrK0w?3sn8izx&T{;OocR$I{=Vee?YBJpSODC#ye%Zd);Fuhnh6m|Lc2+~eEk&)ZsW
> > z`{Zcdjp)!<YqS4v=CjY4<^1D6+ke{~`&Sj!r;C=0vCjRwIq#6P`rZ7=PnqIv;-A>o
> > zZ<Krd^qtb1eKE)XAIp%|KYaaQWR}%VNj87+(=qE)cfC=W^KSj6-?P`VGVIZJ{i}6n
> > z_J6@^rIx?#B>5)i{M*p+O6$Mgs?&?vT|@kyyUw*gv+V89HS3;*#`TJ;_n%t4sB_li
> > zn`>4*zqn%6;>fF0)Gw}(5fA*lW2X4z6`E={OX8lL&523z6?}TNWZu)yFIMDy$|$R`
> > z(3{=vx;N*}nXWxDQ!CB%S7%-cIbIr9vUpqjBd4QfC${Yl+-Wg)+hh&($iEg<A-(<T
> > zu2=lj^TiF<hsmxxuC+WjYtx%;vwQ9H^H1$Iulr@W<KjClzs(;rcOTrj^Y>$Y|9O9;
> > z{>Z9lzF+YF?B9bQs^+9VK7Z(e&Ca*$l^EU!?x^|p?Y})kjQVNo`YdodlHa_%`u03V
> > Tj6@S-|DS2eE8$QE1||jom5H3-
> >
> > literal 0
> > HcmV?d00001
> >
> > diff --git a/tests/iso9660_ce_loop2.iso.gz
> > b/tests/iso9660_ce_loop2.iso.gz new file mode 100644
> > index
> > 0000000000000000000000000000000000000000..f59e676475cfc8376256ba65047451b5ca969e5a
> > GIT binary patch literal 904
> > zcmb2|=3rP?urHZ``Rxt={M#uq3<<mEx`p{35L_s`CiA%N4Zp)eg+;;Xn>`+#@LT?l
> > zg?-)QBTE*}RZ}c{9Q>yELuJ{_9m)%n)Op{A<yr=u*kac&^#9Ml`ui4L@#-85_(4NK
> > ziNtYF2^VRR(nz1p>_2y(y8f5<9>;sh?Uh^KFSyM4EiAJ7cly!4-wLcf!dIHS*s@UA
> > zhCja~?;X4K>u<Bu{%*9^TfJ(h(f3Jt`)~JOvhdyQdCQmmZp8&@wZFSBF0sfs#oxE;
> > z=Bjg6=`r)Y=Zof7+sf~F#{BN6r%eyL=Pm!o7CR;g?thx(CXrJunsYt%PtM_`7M6Se
> > zGvjwOe%S++4__GcO*ZH-(|EOMMjHR8@~P{8|9;f_VP4_v@ZWq^a})BXZrxrVb|;^I
> > zdvnQDuVz1KtAn3ExIKSXw_$VM{>*FgyB}{_HA}l#|K+#ce>Hk9Z<)R1ZpnpS_PvRh
> > z_DlPAH81<~V8yJpuhtYF`?~W><i~B-KR0IEJ&2og<Z#7=C4Wu&nz<!EM(d@u9NZRu
> > zuq^i2d9#?V$(MiIGZd8m+4NCz_q=+cfB)PK?Dq-pJ9kU#=IhIE54FY~PWqGj<7MV=
> > z^TQhZMZbkjt$KZ{e(mA!v!4n4+kLQ}``!9gckV|Xox5#8@#`(KKin$(K09USf$93U
> > z_K53WPu_DY_wc*brGL_UmVGp;5uLLv?egoy4{v@Hs^?t4q*uOo+09Lx3(C@`?%Vuv
> > z62pOdz4dYJ)!p%jS7|-FuX;FflCIpdz|g*Zy{jI5aFi3>>>AfAm$vy?P2AM(q7c7Z
> > zliiOd#<_pJSQ8i4oe>juanG9W#~Cp`pH|ex=zq!#d44%(n}*xhnn~%Ua=oW+DoN`u
> > zI=o2E_4DFp&p`V#t5Y9W&Fk+fG(08dYT5nj(+a7lcUQbrv=84Xx#?wI%$DVw(}a$i
> > ztd?`{KXvk=N&l>uJ+oYOPKCC=-q;m6d6wSpw`r5l&z}A9-B$T}u63rnyC&xpUCJp~
> > z_x|69FDEC@Z?=D|^7ifb{rl`C;(9mde2SEqqq_ZXD9eL-5xx0)|NiG^2tWDh-27Xh
> > c^m5?%o16ExrDG<Y@bmX~KG-skfq{tu09s$LV*mgE
> >
> > literal 0
> > HcmV?d00001
> >
> > diff --git a/tests/iso9660_test.in b/tests/iso9660_test.in
> > index ed0a5bf8d4..44bc08c6df 100644
> > --- a/tests/iso9660_test.in
> > +++ b/tests/iso9660_test.in
> > @@ -12,4 +12,19 @@ fi
> >  "@builddir@/grub-fs-tester" rockridge_joliet
> >  "@builddir@/grub-fs-tester" joliet_1999
> >  "@builddir@/grub-fs-tester" rockridge_1999
> > -"@builddir@/grub-fs-tester" rockridge_joliet_1999
> > \ No newline at end of file
> > +"@builddir@/grub-fs-tester" rockridge_joliet_1999
> > +
> > +echo "Testing for proper recognition of CE loops ... "

Ugh, this should be "echo -n".

> > +for fs in iso9660_ce_loop iso9660_ce_loop2; do
> > +  tempdir=`mktemp -d "${TMPDIR:-/tmp}/${0##*/}.$(date
> > '+%Y%m%d%H%M%S%N').${fs}.XXX"` ||
> > +    { echo "Failed to make temporary directory"; exit 99; }
> > +  gunzip <"$srcdir"/tests/${fs}.iso.gz >"${tempdir}/${fs}.iso" ||
> > exit 99
> > +  output=$(LC_ALL=C timeout -s KILL "60" \
> > +    "@builddir@/grub-fstest" "${tempdir}/${fs}.iso" ls / ) ||
> > ret=$?
> > +  rm -rf "$tempdir"
> > +  if [ "${ret:-0}" -ne 0 -o -n "$output" ]; then
> > +    echo "FAIL ($fs)"
> > +    exit 1
> > +  fi
> > +done
> > +echo "PASS"
> 
> Tested-by: Thomas Schmitt <scdbackup@gmx.net>
> 
> 
> The test passes with unchanged grub-core/fs/iso9660.c.
> 
> It fails with disabled loop breaker and with disabled processing of
> CE at the start of a continuation area.
> The message in test-suite.log is then:
> 
>   Testing for proper recognition of CE loops ...
>   FAIL (iso9660_ce_loop)

Thanks for testing this. I now see that I forgot to not have a
newline after "...". I'll make a v4.

Glenn

