Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F4eoj-0001AE-0C
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2006 08:48:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F4eis-0007dX-Ek
	for grub-devel@gnu.org; Thu, 02 Feb 2006 08:42:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F4eep-0006LL-EK
	for grub-devel@gnu.org; Thu, 02 Feb 2006 08:37:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F4een-0006KK-GB
	for grub-devel@gnu.org; Thu, 02 Feb 2006 08:37:53 -0500
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F4edc-0004Ng-Ux
	for grub-devel@gnu.org; Thu, 02 Feb 2006 08:36:41 -0500
Received: from mail.morph.sk (meta.morph.sk [147.175.55.175])
	by meta.morph.sk (Postfix) with ESMTP id 6EAB3394
	for <grub-devel@gnu.org>; Thu,  2 Feb 2006 14:31:55 +0100 (CET)
Received: from 213.81.186.66 (SquirrelMail authenticated user lkundrak)
	by mail.morph.sk with HTTP; Thu, 2 Feb 2006 14:31:55 +0100 (CET)
Message-ID: <3377.213.81.186.66.1138887115.squirrel@mail.morph.sk>
Date: Thu, 2 Feb 2006 14:31:55 +0100 (CET)
From: "Lubomir Kundrak" <lkundrak@skosi.org>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Rewrite of grub-mkdevicemap
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Feb 2006 13:48:06 -0000

Hello.

I am currently working on BSD port of GRUB, so I first need
the basic utilities to work.  I decided to rewrite
grub-mkdevicemap, because the old version was hard to modify,
and actually didn't use all the information provided by the
kernel.

Actually works with OpenBSD, NetBSD, FreeBSD 5, 6, DragonFly
and Linux.  Please note, that this won't actually build on
non-glibc systems, unless standalone argp and patch for it
from here
http://lists.gnu.org/archive/html/grub-devel/2005-11/msg00162.html
is included.

Changelog entry and uuencoded source file is bellow

2006-01-02  Lubomir Kundrak  <lkundrak@skosi.org>

     * util/i386/pc/grub-mkdevicemap.c: Complete rewrite

begin 644 util/i386/pc/grub-mkdevicemap.c
M"B\J"B`J(&=3DR=3D6(M;6MD979I8V5M87`@+2T@9V5N97)A=3D&4@0DE/4RUT;RUN
M871I=3DF4@9&ES:R!M87`*("H@0V]P>7)I9VAT("A#*2`R,#`V("!,=3D6)O;6ER
M($MU;F1R86L*("H*("H@5&AI<R!P<F]G<F%M(&ES(&9R964@<V]F=3D'=3DA<F4[
M('EO=3D2!C86X@<F5D:7-T<FEB=3D71E(&ET(&%N9"]O<B!M;V1I9GD*("H@:70@
M=3D6YD97(@=3D&AE('1E<FUS(&]F('1H92!'3E4@1V5N97)A;"!0=3D6)L:6,@3&EC
M96YS92!A<R!P=3D6)L:7-H960@8GD@"B`J('1H92!&<F5E(%-O9G1W87)E($9O
M=3D6YD871I;VX[(&5I=3D&AE<B!V97)S:6]N(#(@;V8@=3D&AE($QI8V5N<V4L(&]R
M"B`J("AA=3D"!Y;W5R(&]P=3D&EO;BD@86YY(&QA=3D&5R('9E<G-I;VXN"B`J"B`J
M(%1H:7,@<')O9W)A;2!I<R!D:7-T<FEB=3D71E9"!I;B!T:&4@:&]P92!T:&%T
M(&ET('=3DI;&P@8F4@=3D7-E9G5L+"`@"B`J(&)U=3D"!7251(3U54($%.62!705)2
M04Y463L@=3DVET:&]U=3D"!E=3DF5N('1H92!I;7!L:65D('=3DA<G)A;G1Y(&]F(`H@
M*B!-15)#2$%.5$%"24Q)5%D@;W(@1DE43D534R!&3U(@02!005)424-53$%2
M(%!54E!/4T4N("!3964@=3D&AE"B`J($=3D.52!'96YE<F%L(%!U8FQI8R!,:6-E
M;G-E(&9O<B!M;W)E(&1E=3D&%I;',N"B`J"B`J(%EO=3D2!S:&]U;&0@:&%V92!R
M96-E:79E9"!A(&-O<'D@;V8@=3D&AE($=3D.52!'96YE<F%L(%!U8FQI8R!,:6-E
M;G-E(`H@*B!A;&]N9R!W:71H('1H:7,@<')O9W)A;3L@:68@;F]T+"!W<FET
M92!T;R!T:&4@1G)E92!3;V9T=3DV%R90H@*B!&;W5N9&%T:6]N+"!);F,N+"`U
M,2!&<F%N:VQI;B!3=3D"P@1FEF=3D&@@1FQO;W(L($)O<W1O;BP@34$@(#`R,3$P
M+3$S,#$@(%5300H@*B\*"B-D969I;F4@1$5&055,5%]$25)%0U1/4ED)(B]G
M<G5B(@HC9&5F:6YE($1%1D%53%1?1$5624-%7TU!4`E$149!54Q47T1)4D5#
M5$]262`B+V1E=3DFEC92YM87`B"@HC9&5F:6YE(%!23T=3D.04U%"2)G<G5B+6UK
M9&5V:6-E;6%P(@H*(VEN8VQU9&4@/&-O;F9I9RYH/@HC:6YC;'5D92`\<W1D
M:6\N:#X*(VEN8VQU9&4@/'-T9&QI8BYH/@HC:6YC;'5D92`\97)R;F\N:#X*
M(VEN8VQU9&4@/'-T<FEN9RYH/@HC:6YC;'5D92`\87)G<"YH/@HC:6YC;'5D
M92`\9W)U8B]U=3D&EL+VUI<V,N:#X*(VEN8VQU9&4@/'-Y<R]P87)A;2YH/@H*
M(VEF(&1E9FEN960@*$)31"D*(R!I;F-L=3D61E(#QS>7,O=3D'EP97,N:#X*(R!I
M;F-L=3D61E(#QS>7,O<WES8W1L+F@^"B-E;F1I9B`O*B!"4T0@*B\*"B-I9B!D
M969I;F5D("A?7TYE=3D$)31%]?*0HC(&EN8VQU9&4@/&UA8VAI;F4O8W!U+F@^
M"B,@:6YC;'5D92`\=3D71I;"YH/@HC96YD:68@+RH@7U].971"4T1?7R`J+PH*
M(VEF(&1E9FEN960@*%]?3W!E;D)31%]?*0HC(&EN8VQU9&4@/&UA8VAI;F4O
M8W!U+F@^"B,@:6YC;'5D92`\9&ER96YT+F@^"B,@:6YC;'5D92`\<WES+W-T
M870N:#X*(R!I;F-L=3D61E(#QM86-H:6YE+V)I;W-V87(N:#X*(V5N9&EF("\J
M(%]?3W!E;D)31%]?("HO"@HC9&5F:6YE($))3U-?1$E32U,),'AF9@HC9&5F
M:6YE($))3U-?2$0)"3!X.#`)+RH@3G5M8F5R(&]F(&9I<G-T(&AA<F0M9&ES
M:R!D979I8V4N("`J+PH*(V1E9FEN90E'4E5"7T1)4TM?5%E015].3TY%"3`*
M(V1E9FEN90E'4E5"7T1)4TM?5%E015](1`DQ"B-D969I;F4)1U)50E]$25-+
M7U194$5?1D0),@H*+RH@5&AE(&1E=3DFEC92!M87`N("`J+PIS=3D')U8W0@9W)U
M8E]D:7-K"GL*("!C:&%R(&9I;&5?;F%M95M-05A0051(3$5.73L*("!I;G0@
M;6%T8VAE<SL*("!I;G0@=3D'EP93L)"2\J(%-E92!D969I;F5S(&%B;W9E+B`@
M*B\*?2!G<G5B7V1E=3DFEC95]M87!;0DE/4U]$25-+4UT["@HO*B!#;VUM86YD
M(&QI;F4@87)G=3D6UE;G1S+B`@*B\*<W1R=3D6-T(&%R9W5M96YT<PI[(`H@(&-H
M87(@*F1E=3DFEC95]M87`["GT["@IS=3D&%T:6,@<W1R=3D6-T(&%R9W!?;W!T:6]N
M(&]P=3D&EO;G-;72`]"B`@>PH@("`@>R)D979I8V4M;6%P(BP@)VTG+"`B1DE,
M12(L(#`L"B`@("`@(D]U=3D'!U=3D"!D979I8V4@;6%P('1O($9)3$4@6V1E9F%U
M;'0](B!$149!54Q47T1%5DE#15]-05`@(ETB+"`P?2P*("`@('LB=3DF5R8F]S
M92(L("`@("=3DV)RP@,"P@("`@("`P+"`B4')I;G0@=3DF5R8F]S92!M97-S86=3DE
M<R(L(#!]+`H@("`@>R`P+"`P+"`P+"`P+"`P+"`P('T*("!].PH*8V]N<W0@
M8VAA<B`J87)G<%]P<F]G<F%M7W9E<G-I;VX@/2!04D]'3D%-10H)"0D)("`@
M(B`H(E!!0TM!1T5?3D%-12(I("(*"0D)"2`@(%!!0TM!1T5?5D524TE/3CL*
M8V]N<W0@8VAA<B`J87)G<%]P<F]G<F%M7V)U9U]A9&1R97-S(#T@4$%#2T%'
M15]"54=3D215!/4E0["G-T871I8R!C:&%R(&1O8UM=3D(#T@(D=3DE;F5R871E(&$@
M9&5V:6-E(&UA<"!F:6QE(&%U=3D&]M871I8V%L;'DN(CL*"F-H87(@*G!R;V=3DN
M86UE.PH*:6YT(&=3DR=3D6)?;&%S=3D%]H9"`]($))3U-?2$0@+2`Q.PH*+RH@3F]T
M($]P96Y"4T0M<W!E8VEF:6,L(&)U=3D"!U<V5D(&]N;'D@:6X@3W!E;D)31"!C
M;V1E+B`@*B\*(VEF(&1E9FEN960@*%]?3W!E;D)31%]?*0H*+RH@4V-A;G,@
M9&ER96-T;W)Y('-P96-I9FEE9"!B>2!R;V]T(')E8W5R<VEV96QY('5N=3D&EL
M(&EN(&9I;F1S('1H92!F:6QE(&]F"B`@(&)L;V-K(&1E=3DFEC92!D978N("!)
M;B!C87-E(&1E=3DFEC92!I<R!F;W5N9"P@:71S(&YA;64@:7,@8V]P:65D('1O
M(&9N86UE+`H@("!O=3D&AE<G=3DI<V4@9FYA;64@:7,@=3D6YT;W5C:&5D+B`J+PH*
M:6YT"F=3DE=3D%]D979?9FYA;64@*&-H87(@*F9N86UE+"!D979?=3D"!D978L(&-H
M87(@*G)O;W0I"GL*("!$25(@*F1I<CL*("!S=3D')U8W0@9&ER96YT("IE;G0[
M"@H@(&=3DR=3D6)?=3D71I;%]I;F9O("@B<V5A<F-H:6YG(&9O<B!D979I8V4@,'@E
M,#1X(&EN("5S(BP@9&5V+"!R;V]T*3L*"B`@9&ER(#T@;W!E;F1I<B`H<F]O
M=3D"D["B`@:68@*&1I<B`]/2!.54Q,*0H@("`@>PH@("`@("!G<G5B7W5T:6Q?
M:6YF;R`H(G5N86)L92!T;R!O<&5N("5S.B`E<R(L(')O;W0L('-T<F5R<F]R
M("AE<G)N;RDI.PH@("`@("!R971U<FX@+3$["B`@("!]"@H@('=3DH:6QE("@H
M96YT(#T@<F5A9&1I<B`H9&ER*2DI"B`@("!["B`@("`@('-T<G5C=3D"!S=3D&%T
M('-T.PH@("`@("!C:&%R('!A=3D&A;34%84$%42$Q%3ET@/2`B(CL*"B`@("`@
M('-T<FYC870@*'!A=3D&@L(')O;W0L($U!6%!!5$A,14XI.PH@("`@("!S=3D')N
M8V%T("AP871H+"`B+R(L($U!6%!!5$A,14XI.PH@("`@("!S=3D')N8V%T("AP
M871H+"!E;G0M/F1?;F%M92P@34%84$%42$Q%3BD["@H@("`@("!I9B`H<W1A
M=3D"`H<&%T:"P@)G-T*2`^(#`I"@E["@D@(&=3DR=3D6)?=3D71I;%]I;F9O("@B=3D6YA
M8FQE('1O('-T870@)7,Z("5S(BP@<&%T:"P@<W1R97)R;W(@*&5R<FYO*2D[
M"@D@(&-O;G1I;G5E.PH)?0H*("`@("`@:68@*%-?25-$25(@*'-T+G-T7VUO
M9&4I("8F(&5N=3D"T^9%]N86UE6S!=3D("$]("<N)RD*"6=3DE=3D%]D979?9FYA;64@
M*&9N86UE+"!D978L('!A=3D&@I.PH*("`@("`@:68@*%-?25-"3$L@*'-T+G-T
M7VUO9&4I("8F(&1E=3DB`]/2!S=3D"YS=3D%]R9&5V*0H)<W1R;F-P>2`H9FYA;64L
M('!A=3D&@L($U!6%!!5$A,14XI.PH*("`@("`@:68@*&9N86UE6S!=3D*0H)8G)E
M86L["B`@("!]"@H@("`@8VQO<V5D:7(@*&1I<BD["B`@("!R971U<FX@,#L*
M("!]"@HC96YD:68@+RH@7U]/<&5N0E-$7U\@*B\*"B-I9B!D969I;F5D("A?
M7VDS.#9?7RD*(R!I9B!D969I;F5D("A?7TYE=3D$)31%]?*2`F)B!D969I;F5D
M("A-05A?0DE/4T1)4TM3*0H*:6YT"F=3DE=3D')A=3DW!A<G1I=3D&EO;B`H*2`O*B!8
M6%@Z("UL=3D71I;"`J+PI["B`@<F5T=3D7)N(#,["GT*"B\J(%1H:7,@9G5N8W1I
M;VX@<F5T<FEE=3DF5S(&EN9F]R;6%T:6]N(&9R;VT@=3D&AE($YE=3D$)31"]I,S@V
M(&ME<FYE;"!T;PH@("!C;VYS=3D')U8W0@9&5V:6-E(&UA<"X@($ET(')E=3D'5R
M;G,@;G5M8F5R(&]F(&1I<VMS(&UA=3D&-H960N"B`*("`@5&AE($YE=3D$)31"]I
M,S@V(&YA=3D&EV92!B;V]T;&]A9&5R('!A<W-E<R!C:&5C:W-U;2!O9B!-0E(@
M;V8@96%C:"!"24]3"B`@(&1I<VL@86YD(&ME<FYE;"!T<FEE<R!T;R!M871C
M:"!I=3D"!W:71H(&ET<R!D979I8V5S+B`@270@97AP;W)T<R!T:&4*("`@<F5S
M=3D6QT<R!V:6$@(FUA8VAD97`N9&ES:VEN9F\B('-Y<V-T;"X@(%-E92!B;W1T
M;VT@;V8@/'-Y<R]C<'4N:#X@9F]R"B`@(&UO<F4@9&5T86EL<RX*(`H@("!.
M;W1E(#$Z"B`@("`@1U)50B!D;V5S;B=3DT("AB=3D70@:6UH;R!S:&]U;&0I('!A
M<W,@86YY=3D&AI;F<@;&EK92!T:&%T+"!S;R!W:&5N"B`@("`@<G5N;FEN9R!K
M97)N96P@=3DV%S(&)O;W1E9"!B>2!'4E5"+"!T:&ES(&9U;F-T:6]N(&%L=3DV%Y
M<R!R971U<FYS(#`N"B`*("`@3F]T92`R.@H@("`@($1I<VMI;F9O(&-O;G1A
M:6YS(&EN9F]R;6%T:6]N(&]N;'D@86)O=3D70@:&%R9"!D:7-K<RX@("HO"@II
M;G0*;F5T8G-D7V=3DE=3D%]D:7-K:6YF;R`H*0I["B`@<W1R=3D6-T(&1I<VML:7-T
M("ID:7-K<SL*("!S:7IE7W0@<VEZ93L*("!I;G0@;6EB6S)=3D.PH@(&EN=3D"!N
M9&ES:W,@/2`P.PH@(&EN=3D"!I.PH*("!M:6);,%T@/2!#5$Q?34%#2$1%4#L*
M("!M:6);,5T@/2!#4%5?1$E32TE.1D\["@H@(&EF("AS>7-C=3D&P@*&UI8BP@
M,BP@3E5,3"P@)G-I>F4L($Y53$PL(#`I(#T]("TQ*0H@("`@<F5T=3D7)N("TQ
M.PH*("!D:7-K<R`]("AS=3D')U8W0@9&ES:VQI<W0@*BD@;6%L;&]C("AS:7IE
M*3L*("!I9B`H(2!D:7-K<RD*("`@('L*("`@("`@9W)U8E]U=3D&EL7VEN9F\@
M*")C86XG=3D"!A;&QO8V%T92`E:2!"(&]F(&UE;6]R>2!F;W(@9&ES:VEN9F\@
M<W1R=3D6-T(BP*"0D@("`@("!S:7IE*3L@"B`@("`@(')E=3D'5R;B`M,3L*("`@
M('T*"B`@:68@*'-Y<V-T;"`H;6EB+"`R+"!D:7-K<RP@)G-I>F4L($Y53$PL
M(#`I(#T]("TQ*0H@("`@<F5T=3D7)N("TQ.PH*("`O*B!"24]3(&AA<F0@9&ES
M:R!D979I8V5S("HO"@H@(&9O<B`H:2`](#`[(&D@/"!D:7-K<RT^9&Q?;F)I
M;W-D:7-K<SL@:2LK*0H@("`@>PH@("`@("!S=3D')U8W0@8FEO<V1I<VM?:6YF
M;R`J=3D&AI<R`]("9D:7-K<RT^9&Q?8FEO<V1I<VMS6VE=3D.PH*("`@("`@9W)U
M8E]D979I8V5?;6%P6W1H:7,M/F)I7V1E=3DETN=3D'EP92`]($=3D254)?1$E32U]4
M65!%7TA$.PH@("`@("!I9B`H=3D&AI<RT^8FE?9&5V(#X@9W)U8E]L87-T7VAD
M*0H)9W)U8E]L87-T7VAD(#T@=3D&AI<RT^8FE?9&5V.PH@("`@?0H*("`O*B!.
M871I=3DF4@:&%R9"!D:7-K(&1E=3DFEC97,@*B\*"B`@9F]R("AI(#T@,#L@:2`\
M(&1I<VMS+3YD;%]N;F%T:79E9&ES:W,[(&DK*RD*("`@('L*("`@("`@<W1R
M=3D6-T(&YA=3D&EV961I<VM?:6YF;R`J=3D&AI<R`]("9D:7-K<RT^9&Q?;F%T:79E
M9&ES:W-;:5T["B`@("`@(&EN=3D"!M871C:"`](#`["B`@("`@(&EN=3D"!I.PH*
M("`@("`@:68@*'1H:7,M/FYI7VYM871C:&5S(#X@,2D*"7L*"2`@9W)U8E]U
M=3D&EL7VEN9F\@*"(E<R!C;W)R97-P;VYD<R!T;R!M;W)E('1H86X@;VYE($))
M3U,@9&ES:RXB+`H)"0D@('1H:7,M/FYI7V1E=3DFYA;64I.PH)?0H*("`@("`@
M9F]R("AI(#T@,#L@:2`\('1H:7,M/FYI7VYM871C:&5S.R!I*RLI"@E["@D@
M(&EN=3D"!B:5]D978@/2!D:7-K<RT^9&Q?8FEO<V1I<VMS6W1H:7,M/FYI7V)I
M;W-M871C:&5S6VE=3D72YB:5]D978["B`*"2`@9W)U8E]D979I8V5?;6%P6V)I
M7V1E=3DETN;6%T8VAE<RLK.PH*"2`@:68@*"@A(&UA=3D&-H*2`F)B`H9W)U8E]D
M979I8V5?;6%P6V)I7V1E=3DETN9FEL95]N86UE6S!=3D(#T](#`I*0H)("`@('L*
M"2`@("`@(&UA=3D&-H(#T@8FE?9&5V.PH)("`@("`@;F1I<VMS*RL["@D@("`@
M("!S;G!R:6YT9B`H9W)U8E]D979I8V5?;6%P6V)I7V1E=3DETN9FEL95]N86UE
M+"!-05A0051(3$5.+`H)"2`@("`@("`B+V1E=3DB\E<R5C(BP@=3D&AI<RT^;FE?
M9&5V;F%M92P*"0D@("`@("`@9V5T<F%W<&%R=3D&ET:6]N("@I("L@)V$G*3L*
M"2`@("!]"@E]"@H@("`@("!I9B`H(2!M871C:"D*"7L*"2`@+RH@4')O8F%B
M;'D@:70G<R!R96UO=3DF%B;&4@55-"(&1R:79E(&]R('=3DH871E=3DF5R+B`@*B\*
M"2`@9W)U8E]U=3D&EL7VEN9F\@*")U;F%B;&4@=3D&\@9W5E<W,@0DE/4R!D:7-K
M(&YU;6)E<B!F;W(@9&5V:6-E("5S7&XB+`H)"0D@('1H:7,M/FYI7V1E=3DFYA
M;64I.PH)?0H@("`@?0H*("!F<F5E("AD:7-K<RD["B`@<F5T=3D7)N(&YD:7-K
M<SL*?0H*(R!E;F1I9@DO*B`A7U].971"4T1?7R`J+PH*(R!I9B!D969I;F5D
M("A?7T]P96Y"4T1?7RD*"B\J($1O97,@=3D&AI;F=3DS('-I;6EL87(@=3D&\@=3DVAA
M=3D"!N971B<V1?9V5T7V1I<VMI;F9O*"D@9&]E<R!F;W(@3F5T0E-$"B`@($%S
M($]P96Y"4T0@:7,@:G5S=3D"!O8G-O;&5T92!.971"4T0L(&ET(&ES(&QI=3D'1L
M92!L97-S(&5L96=3DA;G0@86YD"B`@(&QI=3D'1L92!L97-S(&%C8W5R871E(#HI
M("`H3F\@;V9F96YS92P@:G5S=3D"!K:61D:6YG+B`@4F5A;&QY(#IO*2`J+R`*
M"FEN=3D`IO<&5N8G-D7V=3DE=3D%]D:7-K:6YF;R`H*0I["B`@:6YT(&UI8ELT73L*
M("!I;G0@;F1I<VMS(#T@,#L*("!I;G0@:3L*"B`@;6EB6S!=3D(#T@0U1,7TU!
M0TA$15`["B`@;6EB6S%=3D(#T@0U!57T))3U,["B`@;6EB6S)=3D(#T@0DE/4U]$
M25-+24Y&3SL*"B`@9F]R("AI(#T@,#L@:2`\($))3U-?1$E32U,[(&DK*RD*
M("`@('L*("`@("`@8FEO<U]D:7-K:6YF;U]T(&1I<VL["B`@("`@('-I>F5?
M=3D"!S:7IE(#T@<VEZ96]F("AB:6]S7V1I<VMI;F9O7W0I.PH@("`@("!C:&%R
M('!A=3D&A;34%84$%42$Q%3ET@/2`B(CL*("`@("`@9&5V7W0@<F1E=3DCL*"B`@
M("`@(&UI8ELS72`](&D["@H@("`@("!I9B`H<WES8W1L("AM:6(L(#0L("9D
M:7-K+"`F<VEZ92P@3E5,3"P@,"D@/3T@+3$I"@EC;VYT:6YU93L*"B`@("`@
M("\J('-W:71C:"!M86IO<B]M:6YO<B!N=3D6UB97(@*B\*("`@("`@<F1E=3DB`]
M("AD:7-K+F)S9%]D978@)B`P>#`P9F8I(#P\(#@["B`@("`@(')D978@?#T@
M*&1I<VLN8G-D7V1E=3DB`F(#!X9F8P,"D@/CX@.#L*"B`@("`@(&=3DE=3D%]D979?
M9FYA;64@*'!A=3D&@L(')D978L("(O9&5V(BD["@H@("`@("!I9B`H<&%T:%LP
M72D*"7L*"2`@:6YT(&1E=3DFYO(#T@9&ES:RYB:6]S7VYU;6)E<CL*"@D@(&YD
M:7-K<RLK.PH)("!G<G5B7V1E=3DFEC95]M87!;9&5V;F]=3D+FUA=3D&-H97,K*SL*
M"2`@<W1R;F-P>2`H9W)U8E]D979I8V5?;6%P6V1E=3DFYO72YF:6QE7VYA;64L
M('!A=3D&@L($U!6%!!5$A,14XI.PH)("!G<G5B7V1E=3DFEC95]M87!;9&5V;F]=3D
M+G1Y<&4@/2!D979N;R`\($))3U-?2$0*"0D)"0D_($=3D254)?1$E32U]465!%
M7T9$"@D@(`D)"2`@("`@("`@.B!'4E5"7T1)4TM?5%E015](1#L*"7T*("`@
M('T*"B`@<F5T=3D7)N(#`["GT*"B,@96YD:68)+RH@7U]/<&5N0E-$7U\@*B\*
M(V5N9&EF"2\J(%]?:3,X-E]?("HO"@HC:68@9&5F:6YE9"`H0E-$*0H*+RH@
M06QL($)31"!V87)I86YT<R!P<F]V:61E(&QI<W0@;V8@9&ES:R!D979I8V5S
M('1H97D@<F5C;V=3DN:7IE+B`@4V\@=3D&AE>2!M:6=3DH=3D"!B92!U<V5D"B`@(&%S
M(&%L=3D&5R;F%T:79E(&EN9F]R;6%T:6]N('-O=3D7)C92!F;W(@9&5V:6-E(&UA
M<"!C;VYS=3D')U8W1I;VXN"B`*("`@1G)E94)31"]$<F%G;VYF;'DZ"6ME<FXN
M9&ES:W,*("`@3F5T0E-$+T]P96Y"4T0Z"6AW+F1I<VMN86UE<R`J+PH*:6YT
M"F)S9%]G971?9&ES:VYA;65S("AD:7-K=3D'EP97,I"B`@8VAA<B`J9&ES:W1Y
M<&5S6UT["GL*("!C:&%R("HJ<#L*("!C:&%R("ID:7-K;F%M97,["B`@<VEZ
M95]T('-I>F4["B`@:6YT(&UI8ELR73L*"B-I9B!D969I;F5D("A?7T9R965"
M4T1?7RD@?'P@9&5F:6YE9"`H7U]$<F%G;VY&;'E?7RD*"B`@+RH@6%A8.B!A
M;GD@=3DV%Y(&9O<B!S>7-T96US('=3DI=3D&AO=3D70@<WES8W1L;F%M971O;6EB*"D_
M"B`@("`@22!F86EL960@=3D&\@9FEN9"!C;VYS=3D&%N=3D',@9F]R(&ME<FXN9&ES
M:W,@:6X@:&5A9&5R<RX*("`@("!'<G)R<BX@($D@86T@=3DF5R>2!S;W)R>2!A
M8F]U=3D"!T:&%T+B`@06YY=3DV%Y<RP@9&\@=3D&AE>2!C:&%N9V4@870@86QL/R`J
M+PH*("!S:7IE(#T@,CL*("!I9B`H<WES8W1L;F%M971O;6EB*")K97)N+F1I
M<VMS(BP@;6EB+"`F<VEZ92D@/3T@+3$I"B`@("!R971U<FX@+3$["@HC96QS
M90DO*B`A7U]&<F5E0E-$7U\@)B8@(5]?1')A9V]N1FQY7U\@*B\*"B`@;6EB
M6S!=3D(#T@0U1,7TA7.PH@(&UI8ELQ72`]($A77T1)4TM.04U%4SL*"B-E;F1I
M9@H*("!I9B`H<WES8W1L("AM:6(L(#(L($Y53$PL("9S:7IE+"!.54Q,+"`P
M*2`]/2`M,2D*("`@(')E=3D'5R;B`M,3L*"B`@9&ES:VYA;65S(#T@*&-H87(@
M*BD@;6%L;&]C("AS:7IE*3L*("!I9B`H(2!D:7-K;F%M97,I"B`@("!["B`@
M("`@(&=3DR=3D6)?=3D71I;%]I;F9O("@B8V%N)W0@86QL;V-A=3D&4@)6D@0B!O9B!M
M96UO<GD@9F]R(&1I<VL@;&ES=3D"(L('-I>F4I.R`*("`@("`@<F5T=3D7)N("TQ
M.PH@("`@?0H*("!I9B`H<WES8W1L("AM:6(L(#(L(&1I<VMN86UE<RP@)G-I
M>F4L($Y53$PL(#`I(#T]("TQ*0H@("`@<F5T=3D7)N("TQ.PH*("!F;W(@*'`@
M/2`F9&ES:W1Y<&5S6S!=3D.R`J<#L@<"LK*0H@("`@>PH@("`@("!C:&%R("ID
M:7-K<R`](&1I<VMN86UE<SL*"7=3DH:6QE("@H9&ES:W,@/2!S=3D')S=3D'(@*&1I
M<VMS+"`J<"DI*0H)("!["@D@("`@:6YT(&1I<VMN=3D6T["@H)("`@(&1I<VMN
M=3D6T@/2!A=3D&]I("@F9&ES:W-;,ETI.PH)("`@('-W:71C:"`H*G!;,%TI"@D@
M("`@("!["@D@("`@("!C87-E("=3DF)SH*"0EG<G5B7V1E=3DFEC95]M87!;9&ES
M:VYU;5TN;6%T8VAE<RLK.PH)"6=3DR=3D6)?9&5V:6-E7VUA<%MD:7-K;G5M72YT
M>7!E(#T@1U)50E]$25-+7U194$5?1D0["@D)<VYP<FEN=3D&8@*&=3DR=3D6)?9&5V
M:6-E7VUA<%MD:7-K;G5M72YF:6QE7VYA;64L"@D)"2!-05A0051(3$5.+"`B
M+V1E=3DB]F9"5I82(L(&1I<VMN=3D6TI.PH)"6)R96%K.PH)("`@("`@8V%S92`G
M=3DR<Z"@D)9W)U8E]L87-T7VAD*RL["@D)9W)U8E]D979I8V5?;6%P6V=3DR=3D6)?
M;&%S=3D%]H9%TN;6%T8VAE<RLK.PH)"6=3DR=3D6)?9&5V:6-E7VUA<%MG<G5B7VQA
M<W1?:&1=3D+G1Y<&4@/2!'4E5"7T1)4TM?5%E015](1#L*"0ES;G!R:6YT9B`H
M9W)U8E]D979I8V5?;6%P6V=3DR=3D6)?;&%S=3D%]H9%TN9FEL95]N86UE+`H)"0D@
M34%84$%42$Q%3BP@(B]D978O:&0E:6$B+"!D:7-K;G5M*3L*"0EB<F5A:SL*
M"2`@("`@(&-A<V4@)W,G.@H)"6=3DR=3D6)?;&%S=3D%]H9"LK.PH)"6=3DR=3D6)?9&5V
M:6-E7VUA<%MG<G5B7VQA<W1?:&1=3D+FUA=3D&-H97,K*SL*"0EG<G5B7V1E=3DFEC
M95]M87!;9W)U8E]L87-T7VAD72YT>7!E(#T@1U)50E]$25-+7U194$5?2$0[
M"@D)<VYP<FEN=3D&8@*&=3DR=3D6)?9&5V:6-E7VUA<%MG<G5B7VQA<W1?:&1=3D+F9I
M;&5?;F%M92P*"0D)34%84$%42$Q%3BP@(B]D978O<V0E:6$B+"!D:7-K;G5M
M*3L*"0EB<F5A:SL*"2`@("`@('T*"2`@("!D:7-K<RLK.PH)("!]"B`@("!]
M"@H@(&9R964@*&1I<VMN86UE<RD["B`@<F5T=3D7)N(#`["GT*"B-E;F1I9@DO
M*B!"4T0@*B\*"B-I9B!D969I;F5D("A?7VQI;G5X7U\I"@HO*B!2;W5T:6YE
M(&9O<B!G971T:6YG(&EN9F]R;6%T:6]N(&%B;W5T(&1I<VMS(&9R;VT@3&EN
M=3D7@G<R!P<F]C9G,*("`*("`@,2XI(%5S:6YG("]P<F]C+VED92!A;F0@+W!R
M;V,O<V-S:2!W;W5L9"!B92!A(&=3DO;V0@:61E82!I9B!A;&P*("`@("`@(%-#
M4TD@86YD(%-#4TDM4T%402!D<FEV97)S(&EM<&QE;65N=3D&5D("]P<F]C+W-C
M<VD@:6YT97)F86-E+B`*("`@("`@(%-O('=3DE(&1O;B=3DT('5S92!T:&ES+@H*
M("`@,BXI($5$1"!B:6]S('-U<'!O<G0@=3DV]U;&0@8F4@9W)E870N(#(N-B!,
M:6YU>"!S=3D7!P;W)T<R!I=3D"X*("`@("`@($YO=3D"!Y970@:6UP;&5M96YT960@
M:&5R92X*"B`@(#,N*2!792!C86X@9&EG(&YA;65S(&]F(&1I<VMS(&9R;VT@
M+W!R;V,O<&%R=3D&ET:6]N<RX*("`@("`@($5V97)Y=3D&AI;F<@=3D&AA=3D"!D;V5S
M(&YO=3D"!E;F0@=3DVET:"!N=3D6UB97(@:7,@8V]N<VED97)E9"!T;R!B90H@("`@
M("`@82!D:7-K+B`J+PH*:6YT"FQI;G5X7V=3DE=3D%]H9',@*"D*>PH@(&EN=3D"!N
M9&ES:W,@/2`P.PH@($9)3$4@*G!A<G1I=3D&EO;G,["B`@8VAA<B!D979;34%8
M4$%42$Q%3ET["@H@('!A<G1I=3D&EO;G,@/2!F;W!E;B`H(B]P<F]C+W!A<G1I
M=3D&EO;G,B+"`B<B(I.PH@(&EF("AP87)T:71I;VYS(#T]($Y53$PI"B`@("![
M"B`@("`@(&=3DR=3D6)?=3D71I;%]I;F9O("@B+W!R;V,O<&%R=3D&ET:6]N<SH@)7,B
M+"!S=3D')E<G)O<B`H97)R;F\I*3L*("`@("`@<F5T=3D7)N("TQ.PH@("`@?0H*
M("!W:&EL92`H9V5T8R`H<&%R=3D&ET:6]N<RD@(3T@)UQN)RD["2\J('-K:7`@
M:&5A9&5R("HO"B`@=3DVAI;&4@*&9S8V%N9B`H<&%R=3D&ET:6]N<RP@(B5S)7,E
M<R5S7&XB+"!D978L(&1E=3DBP@9&5V+"!D978I("$]($5/1BD*("`@('L@"B`@
M("`@(&EF("@A:7-D:6=3DI=3D"`H9&5V6W-T<FQE;B`H9&5V*2TQ72DI"@E["@D@
M(&=3DR=3D6)?;&%S=3D%]H9"LK.PH)("!N9&ES:W,K*SL*"2`@9W)U8E]D979I8V5?
M;6%P6V=3DR=3D6)?;&%S=3D%]H9%TN;6%T8VAE<RLK.PH)("!G<G5B7V1E=3DFEC95]M
M87!;9W)U8E]L87-T7VAD72YT>7!E(#T@1U)50E]$25-+7U194$5?2$0["@D@
M('-N<')I;G1F("AG<G5B7V1E=3DFEC95]M87!;9W)U8E]L87-T7VAD72YF:6QE
M7VYA;64L"@D)("`@34%84$%42$Q%3BP@(B]D978O)7,B+"!D978I.PH)?0H@
M("`@?0H*("!F8VQO<V4@*'!A<G1I=3D&EO;G,I.PH@(')E=3D'5R;B!N9&ES:W,[
M"GT*"B\J(#0N*2!&;&]P<&EE<R!D;VXG=3D"!H879E('!A<G1I=3D&EO;G,N54=3DE
M=3D"!N=3D6UB97(@;V8@9FQO<'!I97,*("`@("`@(&9R;VT@+W!R;V,O9&5V:6-E
M<R`@*B\*"FEN=3D`IL:6YU>%]G971?9F1S("@I"GL*("!I;G0@;F1I<VMS(#T@
M,#L*("!&24Q%("ID979I8V5S.PH@(&-H87(@9&5V6TU!6%!!5$A,14Y=3D.PH*
M("!D979I8V5S(#T@9F]P96X@*"(O<')O8R]D979I8V5S(BP@(G(B*3L*("!I
M9B`H9&5V:6-E<R`]/2!.54Q,*0H@("`@>PH@("`@("!G<G5B7W5T:6Q?:6YF
M;R`H(B]P<F]C+V1E=3DFEC97,Z("5S(BP@<W1R97)R;W(@*&5R<FYO*2D["B`@
M("`@(')E=3D'5R;B`M,3L*("`@('T*"B`@=3DVAI;&4@*&9S8V%N9B`H9&5V:6-E
M<RP@(B5S)7-<;B(L(&1E=3DBP@9&5V*2`A/2!%3T8I"B`@("!["B`@("`@(&EF
M("AS=3D')C;7`@*&1E=3DBP@(F9D(BD@/3T@,"D*("`@("`@("!["B`@("`@("`@
M("!G<G5B7V1E=3DFEC95]M87!;;F1I<VMS72YM871C:&5S*RL["B`@("`@("`@
M("!G<G5B7V1E=3DFEC95]M87!;;F1I<VMS72YT>7!E(#T@1U)50E]$25-+7U19
M4$5?2$0["B`@("`@("`@("!S;G!R:6YT9B`H9W)U8E]D979I8V5?;6%P6VYD
M:7-K<UTN9FEL95]N86UE+`H@("`@("`@("`@("`@("`@("`@34%84$%42$Q%
M3BP@(B]D978O9F0E:2(L(&YD:7-K<RD["B`@("`@("`@("!N9&ES:W,K*SL*
M("`@("`@("!]"B`@("!]"@H@(&9C;&]S92`H9&5V:6-E<RD["B`@<F5T=3D7)N
M(&YD:7-K<SL*?0H*(V5N9&EF"2\J(%]?;&EN=3D7A?7R`J+PH*+RH@0V%L;',@
M3U,O;6%C:&EN92!D97!E;F1E;G0@<F]U=3D&EN97,@=3D&\@8V]N<W1R=3D6-T('1H
M92!M87`L(&]R9&5R960@8GD*("`@<F5S=3D6QT(&%C8W5R86-Y+B`J+PH*=3DF]I
M9`IG971?;6%P("@I"GL*"B-I9B!D969I;F5D("A"4T0I"B,@:68@9&5F:6YE
M9"`H7U].971"4T1?7RD*"B`@:68@*&YE=3D&)S9%]G971?9&ES:VEN9F\@*"D@
M/B`P*0H@("`@"@D@("`@34%84$%42$Q%3BP@>PH@("`@("!C:&%R("ID:7-K
M=3D'EP97-;72`]"@E["@D@(")F9"(L("\J(&9L;W!P>2`J+PH)("`P"@E].PH@
M("`@("!B<V1?9V5T7V1I<VMN86UE<R`H9&ES:W1Y<&5S*3L*("`@('T*("!E
M;'-E"B`@("!["B`@("`@(&-H87(@*F1I<VMT>7!E<UM=3D(#T*"7L*"2`@(F9D
M(BP@+RH@9FQO<'!Y("HO"@D@(")W9"(L("\J($E$12`J+PH)("`B<V0B+"`O
M*B!30U-)("HO"@D@(#`*"7T["B`@("`@(&)S9%]G971?9&ES:VYA;65S("AD
M:7-K=3D'EP97,I.PH@("`@?0H*(R!E;&EF(&1E9FEN960@*%]?3W!E;D)31%]?
M*0H*("!I9B`H;W!E;F)S9%]G971?9&ES:VEN9F\@*"D@/3T@,"D*("`@('L*
M("`@("`@8VAA<B`J9&ES:W1Y<&5S6UT@/0H)>PH)("`B9F0B+"`O*B!F;&]P
M<'D@*B\*"2`@(G=3DD(BP@+RH@241%("HO"@D@(")S9"(L("\J(%-#4TD@*B\*
M"2`@,`H)?3L*("`@("`@8G-D7V=3DE=3D%]D:7-K;F%M97,@*&1I<VMT>7!E<RD[
M"B`@("!]"@HC(&5L<V4)+RH@(5]?3F5T0E-$7U\@)B8@(5]?3W!E;D)31%]?
M("HO"@H@('L*("`@(&-H87(@*F1I<VMT>7!E<UM=3D(#T*("`@("`@>PH)(F9D
M(BP@+RH@9FQO<'!Y("HO"@DB860B+"`O*B!)1$4@*B\*"2)D82(L("\J($E$
M12`J+PH)(G-D(BP@+RH@4T-322`J+PH),`H@("`@("!].PH@("`@("!B<V1?
M9V5T7V1I<VMN86UE<R`H9&ES:W1Y<&5S*3L*("!]"@HC("!W87)N:6YG(")4
M:&ES($)31"!V87)I86YT(&ES(&YO=3D"!S=3D7!P;W)T960@>65T(@HC(&5N9&EF
M"B-E;&EF(&1E9FEN960@*%]?;&EN=3D7A?7RD*"B`@;&EN=3D7A?9V5T7VAD<R`H
M*3L*("!L:6YU>%]G971?9F1S("@I.PH*(V5L<V4*(R!E<G)O<B`B5&AI<R!/
M4R!I<R!N;W0@<W5P<&]R=3D&5D(@HC96YD:68*"GT*"B\J($]U=3D'!U=3D',@=3D&AE
M(&UA<"!C;VYS=3D')U8W1E9"!B>2!G971?;6%P*"D@=3D&\@82!D979I8V4@;6%P
M(&9I;&4N("HO"@IV;VED"F1U;7!?;6%P("AS=3D')U8W0@87)G=3D6UE;G1S("IA
M<F=3DS*0I["B`@1DE,12`J;W5T<'5T.PH@(&EN=3D"!I.PH*("!I9B`H<W1R8VUP
M("AA<F=3DS+3YD979I8V5?;6%P+"`B+2(I(#T](#`I"B`@("!["B`@("`@(&]U
M=3D'!U=3D"`]('-T9&]U=3D#L*("`@('T*("!E;'-E"B`@("!["B`@("`@(&]U=3D'!U
M=3D"`](&9O<&5N("AA<F=3DS+3YD979I8V5?;6%P+"`B=3DR(I.PH@("`@("!I9B`H
M;W5T<'5T(#T]($Y53$PI"@E["@D@(&=3DR=3D6)?=3D71I;%]E<G)O<B`H(G5N86)L
M92!T;R!O<&5N("5S.B`E<R(L"@D)"2`@(&%R9W,M/F1E=3DFEC95]M87`L('-T
M<F5R<F]R("AE<G)N;RDI.PH)?0H@("`@?0H*("!F;W(@*&D@/2`P.R!I(#P@
M0DE/4U]$25-+4SL@:2LK*0H@("`@>PH@("`@("!I9B`H9W)U8E]D979I8V5?
M;6%P6VE=3D+G1Y<&4I"@E["@D@(&9P<FEN=3D&8@*&]U=3D'!U=3D"P@(B@E<R5I*5QT
M)7-<;B(L"@D)("`@9W)U8E]D979I8V5?;6%P6VE=3D+G1Y<&4@/3T@1U)50E]$
M25-+7U194$5?2$0@/R`B:&0B(#H*"0D@("!G<G5B7V1E=3DFEC95]M87!;:5TN
M=3D'EP92`]/2!'4E5"7T1)4TM?5%E015]&1"`_(")F9"(@.@H)"2`@("(_/S\B
M+`H)"2`@(&D@/"!"24]37TA$(#\@:2`Z(&D@+2!"24]37TA$+`H)"2`@(&=3DR
M=3D6)?9&5V:6-E7VUA<%MI72YF:6QE7VYA;64I.PH)?0H@('T*?0H*<W1A=3D&EC
M(&5R<F]R7W0*<&%R<V5?;W!T("AI;G0@:V5Y+"!C:&%R("IA<F<L('-T<G5C
M=3D"!A<F=3DP7W-T871E("IS=3D&%T92D*>R`*("!S=3D')U8W0@87)G=3D6UE;G1S("IA
M<F=3DS(#T@<W1A=3D&4M/FEN<'5T.PH@"B`@<W=3DI=3D&-H("AK97DI"B`@("!["B`@
M("!C87-E("=3DM)SH*("`@("`@87)G<RT^9&5V:6-E7VUA<"`](&%R9SL*("`@
M("`@8G)E86L["B`@("!C87-E("=3DV)SH*("`@("`@=3DF5R8F]S:71Y*RL["B`@
M("`@(&)R96%K.PH@("`@9&5F875L=3D#H*("`@("`@<F5T=3D7)N($%21U!?15)2
M7U5.2TY/5TX["B`@("!]"B`@<F5T=3D7)N(#`["GT*(`IS=3D&%T:6,@<W1R=3D6-T
M(&%R9W`@87)G<"`]('MO<'1I;VYS+"!P87)S95]O<'0L($Y53$PL(&1O8RP@
M,"P@,"P@,'T["@II;G0*;6%I;B`H:6YT(&%R9V,L(&-H87(@*F%R9W9;72D*
M>PH@('-T<G5C=3D"!A<F=3DU;65N=3D',@87)G<R`]"B`@("!["B`@("`@("YD979I
M8V5?;6%P(#T@1$5&055,5%]$159)0T5?34%0+`H@("`@?3L*"B`@<')O9VYA
M;64@/2!04D]'3D%-13L*("!A<F=3DP7W!A<G-E("@F87)G<"P@87)G8RP@87)G
M=3DBP@,"P@,"P@)F%R9W,I.PH*("!G971?;6%P("@I.PH@(&1U;7!?;6%P("@F
787)G<RD["@H@(')E=3D'5R;B`P.PI]"@I?
`
end

-------------------------------------------------------------------------=
--
  o        Lubomir Kundrak
 =B0O=B0        <lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)        SKOSI -- Slovak OpenSource Initiative
-------------------------------------------------------------------------=
--



