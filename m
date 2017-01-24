Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVqH6-0000oe-Op
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 20:51:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37363)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVqH3-0000oE-4e
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:51:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVqH1-0003Hp-Ml
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:51:53 -0500
Received: from mail-ua0-x22b.google.com ([2607:f8b0:400c:c08::22b]:35029)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cVqH1-0003Hi-HW
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:51:51 -0500
Received: by mail-ua0-x22b.google.com with SMTP id y9so124529789uae.2
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 17:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Q/+0OlPRsF2jzPoAnYQdXP3UOUcFrtUHSfZ1BLMlhhc=;
	b=RsYAmtKsIM5+j6NhpcQ/w88pilqRg/rYDpFhYqV749GrRgW17BsoBPKIUX9HX09z3O
	wdWe9Y71ZdTm6bwyWwKIdZ/ClLcju+s286vN6pHb49PNwKGbqejt/fn+q+myAlXoScXf
	L3LNJCzyDJp4DhjkKDf+sTWP0IY0Eed0xQeYV5lgtTabMS1nSNc3ASXSg4bYjqr/hEwY
	KoEPpAOpdVUZ4B/R3WeY8xWiMmFOr5rzcxqw9lnSs6e+gkMFFChNSx7GrgTrg1LcPk+8
	G4yywvAorKQTanXZlVwy3MAPyywaShvoH/U9eRNFSocXAJ6xJlixmv9CIP5Jz5MQM9O2
	7PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Q/+0OlPRsF2jzPoAnYQdXP3UOUcFrtUHSfZ1BLMlhhc=;
	b=gImz8MDPOxEzjzkJn37TpTIP67GJ6fuacYtk1ACfqETiGbGf0C84vm5j9FXg1yk8d3
	lelM5JKR0v8T6fWFeNglMW/mmKFPk6OnXN6ldBTRCVGqlKrN8KhWDzl0wMUfnCLLuHWL
	AcYUu8jL41iWPzN+d4mjTbUwilYhcHj7cUs0B6l2XiTklzbgOkbv0zgP78odsK8+WKg3
	DCnBsuCT+i6qZu89quF7v9isTtBQ/7L2FzwG97QZ1mPnVHrPmTW2plVJ4vBCwZV4rdml
	T7R+xR6yeqVQ7gqNT1crscY29BQmKxZAOWK1UoO2ThFdTZDXvFQVhE5iX8Ke9k5KVlTu
	0olA==
X-Gm-Message-State: AIkVDXKIkX/0ukwer7d/i4X3bs61qh4V7zqlGA/cum0DdbgPbzul58AsxER0xEcC5Wj7ir3nokOihUbir+RTQA==
X-Received: by 10.176.3.35 with SMTP id 32mr13764819uat.163.1485222710558;
	Mon, 23 Jan 2017 17:51:50 -0800 (PST)
MIME-Version: 1.0
References: <56e50bb23d7a8_5d6aabd33094490@ss1435.mail>
	<56E518E9.3010304@gmail.com>
	<CAA91j0UnEHFEBPVwXjsynhBSrwBRUyzX9NRSqETVpu+VnQuw=A@mail.gmail.com>
In-Reply-To: <CAA91j0UnEHFEBPVwXjsynhBSrwBRUyzX9NRSqETVpu+VnQuw=A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 24 Jan 2017 01:51:40 +0000
Message-ID: <CAEaD8JPR5DFxjQiFq6LiL+89h_g2Np_KTpvYPEjA=4rMJvaxog@mail.gmail.com>
Subject: Re: Unreachable code in mkimagexx (Fwd: New Defects reported by
	Coverity Scan for GRUB)
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11359e5e13469d0546cd5c03
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Jan 2017 01:51:54 -0000

--001a11359e5e13469d0546cd5c03
Content-Type: text/plain; charset=UTF-8

They're used only for arm (32-bit). So they don't need to work for 64-bit.

On Mon, 14 Mar 2016, 10:01 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> On Sun, Mar 13, 2016 at 10:38 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> >
> > We probably need to #ifdef this section for MKIMAGE_ELF64 case only, it
> > makes no sense to compile it for 32 bit target.
> >
>
> Hmm ... why translate_relocation_pe, translate_relocation_raw and
> classify_raw_reloc are not target size specific in the first place?
> They take Elf_Addr parameters so cannot work for both 32 and 64 bit
> targets at the same time.
>
>
>
>
> >
> ________________________________________________________________________________________________________
> > *** CID 158599:    (DEADCODE)
> > /util/grub-mkimagexx.c: 1317 in translate_relocation_pe()
> > 1311              break;
> > 1312            }
> > 1313           break;
> > 1314         case EM_AARCH64:
> > 1315           switch (ELF_R_TYPE (info))
> > 1316            {
> >>>>     CID 158599:    (DEADCODE)
> >>>>     Execution cannot reach this statement: "case 257U:".
> > 1317            case R_AARCH64_ABS64:
> > 1318              {
> > 1319                ctx->current_address
> > 1320                  = add_fixup_entry (&ctx->lst,
> > 1321                                     GRUB_PE32_REL_BASED_DIR64,
> > 1322                                     addr, 0, ctx->current_address,
> > /util/grub-mkimagexx.c: 1331 in translate_relocation_pe()
> > 1325              break;
> > 1326              /* Relative relocations do not require fixup entries.
> */
> > 1327            case R_AARCH64_CALL26:
> > 1328            case R_AARCH64_JUMP26:
> > 1329              break;
> > 1330              /* Page-relative relocations do not require fixup
> entries. */
> >>>>     CID 158599:    (DEADCODE)
> >>>>     Execution cannot reach this statement: "case 275U:".
> > 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> > 1332              /* We page-align the whole kernel, so no need
> > 1333                 for fixup entries.
> > 1334              */
> > 1335            case R_AARCH64_ADD_ABS_LO12_NC:
> > 1336            case R_AARCH64_LDST64_ABS_LO12_NC:
> > /util/grub-mkimagexx.c: 1335 in translate_relocation_pe()
> > 1329              break;
> > 1330              /* Page-relative relocations do not require fixup
> entries. */
> > 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> > 1332              /* We page-align the whole kernel, so no need
> > 1333                 for fixup entries.
> > 1334              */
> >>>>     CID 158599:    (DEADCODE)
> >>>>     Execution cannot reach this statement: "case 277U:".
> > 1335            case R_AARCH64_ADD_ABS_LO12_NC:
> > 1336            case R_AARCH64_LDST64_ABS_LO12_NC:
> > 1337              break;
> > 1338
> > 1339            default:
> > 1340              grub_util_error (_("relocation 0x%x is not implemented
> yet"),
> > /util/grub-mkimagexx.c: 1328 in translate_relocation_pe()
> > 1322                                     addr, 0, ctx->current_address,
> > 1323                                     image_target);
> > 1324              }
> > 1325              break;
> > 1326              /* Relative relocations do not require fixup entries.
> */
> > 1327            case R_AARCH64_CALL26:
> >>>>     CID 158599:    (DEADCODE)
> >>>>     Execution cannot reach this statement: "case 282U:".
> > 1328            case R_AARCH64_JUMP26:
> > 1329              break;
> > 1330              /* Page-relative relocations do not require fixup
> entries. */
> > 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> > 1332              /* We page-align the whole kernel, so no need
> > 1333                 for fixup entries.
> > /util/grub-mkimagexx.c: 1327 in translate_relocation_pe()
> > 1321                                     GRUB_PE32_REL_BASED_DIR64,
> > 1322                                     addr, 0, ctx->current_address,
> > 1323                                     image_target);
> > 1324              }
> > 1325              break;
> > 1326              /* Relative relocations do not require fixup entries.
> */
> >>>>     CID 158599:    (DEADCODE)
> >>>>     Execution cannot reach this statement: "case 283U:".
> > 1327            case R_AARCH64_CALL26:
> > 1328            case R_AARCH64_JUMP26:
> > 1329              break;
> > 1330              /* Page-relative relocations do not require fixup
> entries. */
> > 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> > 1332              /* We page-align the whole kernel, so no need
> > /util/grub-mkimagexx.c: 1336 in translate_relocation_pe()
> > 1330              /* Page-relative relocations do not require fixup
> entries. */
> > 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> > 1332              /* We page-align the whole kernel, so no need
> > 1333                 for fixup entries.
> > 1334              */
> > 1335            case R_AARCH64_ADD_ABS_LO12_NC:
> >>>>     CID 158599:    (DEADCODE)
> >>>>     Execution cannot reach this statement: "case 286U:".
> > 1336            case R_AARCH64_LDST64_ABS_LO12_NC:
> > 1337              break;
> > 1338
> > 1339            default:
> > 1340              grub_util_error (_("relocation 0x%x is not implemented
> yet"),
> > 1341                               (unsigned int) ELF_R_TYPE (info));
> >
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11359e5e13469d0546cd5c03
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">They&#39;re used only for arm (32-bit). So they don&#39;t ne=
ed to work for 64-bit.</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 14 Mar 2016, 10:01 =
Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail=
.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Sun, Mar 13,=
 2016 at 10:38 AM, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.c=
om" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote=
:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; We probably need to #ifdef this section for MKIMAGE_ELF64 case only, i=
t<br class=3D"gmail_msg">
&gt; makes no sense to compile it for 32 bit target.<br class=3D"gmail_msg"=
>
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Hmm ... why translate_relocation_pe, translate_relocation_raw and<br class=
=3D"gmail_msg">
classify_raw_reloc are not target size specific in the first place?<br clas=
s=3D"gmail_msg">
They take Elf_Addr parameters so cannot work for both 32 and 64 bit<br clas=
s=3D"gmail_msg">
targets at the same time.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; ______________________________________________________________________=
__________________________________<br class=3D"gmail_msg">
&gt; *** CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br class=3D"gmail_msg">
&gt; /util/grub-mkimagexx.c: 1317 in translate_relocation_pe()<br class=3D"=
gmail_msg">
&gt; 1311=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1312=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg"=
>
&gt; 1313=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br class=3D"gmail_=
msg">
&gt; 1314=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EM_AARCH64:<br class=3D"gma=
il_msg">
&gt; 1315=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (ELF_R_TYPE (info)=
)<br class=3D"gmail_msg">
&gt; 1316=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg"=
>
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0Execution cannot reach this statement: =
&quot;case 257U:&quot;.<br class=3D"gmail_msg">
&gt; 1317=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ABS64:<br=
 class=3D"gmail_msg">
&gt; 1318=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gma=
il_msg">
&gt; 1319=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctx-&gt;cu=
rrent_address<br class=3D"gmail_msg">
&gt; 1320=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D=
 add_fixup_entry (&amp;ctx-&gt;lst,<br class=3D"gmail_msg">
&gt; 1321=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_PE32=
_REL_BASED_DIR64,<br class=3D"gmail_msg">
&gt; 1322=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0addr, 0, =
ctx-&gt;current_address,<br class=3D"gmail_msg">
&gt; /util/grub-mkimagexx.c: 1331 in translate_relocation_pe()<br class=3D"=
gmail_msg">
&gt; 1325=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1326=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Relative reloc=
ations do not require fixup entries. */<br class=3D"gmail_msg">
&gt; 1327=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_CALL26:<b=
r class=3D"gmail_msg">
&gt; 1328=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_JUMP26:<b=
r class=3D"gmail_msg">
&gt; 1329=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1330=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Page-relative =
relocations do not require fixup entries. */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0Execution cannot reach this statement: =
&quot;case 275U:&quot;.<br class=3D"gmail_msg">
&gt; 1331=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADR_PREL_=
PG_HI21:<br class=3D"gmail_msg">
&gt; 1332=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* We page-align =
the whole kernel, so no need<br class=3D"gmail_msg">
&gt; 1333=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for =
fixup entries.<br class=3D"gmail_msg">
&gt; 1334=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br class=3D"gm=
ail_msg">
&gt; 1335=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADD_ABS_L=
O12_NC:<br class=3D"gmail_msg">
&gt; 1336=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_LDST64_AB=
S_LO12_NC:<br class=3D"gmail_msg">
&gt; /util/grub-mkimagexx.c: 1335 in translate_relocation_pe()<br class=3D"=
gmail_msg">
&gt; 1329=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1330=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Page-relative =
relocations do not require fixup entries. */<br class=3D"gmail_msg">
&gt; 1331=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADR_PREL_=
PG_HI21:<br class=3D"gmail_msg">
&gt; 1332=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* We page-align =
the whole kernel, so no need<br class=3D"gmail_msg">
&gt; 1333=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for =
fixup entries.<br class=3D"gmail_msg">
&gt; 1334=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br class=3D"gm=
ail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0Execution cannot reach this statement: =
&quot;case 277U:&quot;.<br class=3D"gmail_msg">
&gt; 1335=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADD_ABS_L=
O12_NC:<br class=3D"gmail_msg">
&gt; 1336=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_LDST64_AB=
S_LO12_NC:<br class=3D"gmail_msg">
&gt; 1337=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1338<br class=3D"gmail_msg">
&gt; 1339=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br class=3D"gma=
il_msg">
&gt; 1340=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (=
_(&quot;relocation 0x%x is not implemented yet&quot;),<br class=3D"gmail_ms=
g">
&gt; /util/grub-mkimagexx.c: 1328 in translate_relocation_pe()<br class=3D"=
gmail_msg">
&gt; 1322=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0addr, 0, =
ctx-&gt;current_address,<br class=3D"gmail_msg">
&gt; 1323=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_tar=
get);<br class=3D"gmail_msg">
&gt; 1324=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gma=
il_msg">
&gt; 1325=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1326=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Relative reloc=
ations do not require fixup entries. */<br class=3D"gmail_msg">
&gt; 1327=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_CALL26:<b=
r class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0Execution cannot reach this statement: =
&quot;case 282U:&quot;.<br class=3D"gmail_msg">
&gt; 1328=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_JUMP26:<b=
r class=3D"gmail_msg">
&gt; 1329=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1330=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Page-relative =
relocations do not require fixup entries. */<br class=3D"gmail_msg">
&gt; 1331=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADR_PREL_=
PG_HI21:<br class=3D"gmail_msg">
&gt; 1332=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* We page-align =
the whole kernel, so no need<br class=3D"gmail_msg">
&gt; 1333=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for =
fixup entries.<br class=3D"gmail_msg">
&gt; /util/grub-mkimagexx.c: 1327 in translate_relocation_pe()<br class=3D"=
gmail_msg">
&gt; 1321=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_PE32=
_REL_BASED_DIR64,<br class=3D"gmail_msg">
&gt; 1322=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0addr, 0, =
ctx-&gt;current_address,<br class=3D"gmail_msg">
&gt; 1323=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_tar=
get);<br class=3D"gmail_msg">
&gt; 1324=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gma=
il_msg">
&gt; 1325=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1326=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Relative reloc=
ations do not require fixup entries. */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0Execution cannot reach this statement: =
&quot;case 283U:&quot;.<br class=3D"gmail_msg">
&gt; 1327=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_CALL26:<b=
r class=3D"gmail_msg">
&gt; 1328=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_JUMP26:<b=
r class=3D"gmail_msg">
&gt; 1329=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1330=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Page-relative =
relocations do not require fixup entries. */<br class=3D"gmail_msg">
&gt; 1331=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADR_PREL_=
PG_HI21:<br class=3D"gmail_msg">
&gt; 1332=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* We page-align =
the whole kernel, so no need<br class=3D"gmail_msg">
&gt; /util/grub-mkimagexx.c: 1336 in translate_relocation_pe()<br class=3D"=
gmail_msg">
&gt; 1330=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Page-relative =
relocations do not require fixup entries. */<br class=3D"gmail_msg">
&gt; 1331=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADR_PREL_=
PG_HI21:<br class=3D"gmail_msg">
&gt; 1332=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* We page-align =
the whole kernel, so no need<br class=3D"gmail_msg">
&gt; 1333=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for =
fixup entries.<br class=3D"gmail_msg">
&gt; 1334=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br class=3D"gm=
ail_msg">
&gt; 1335=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_ADD_ABS_L=
O12_NC:<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0CID 158599:=C2=A0 =C2=A0 (DEADCODE)<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0Execution cannot reach this statement: =
&quot;case 286U:&quot;.<br class=3D"gmail_msg">
&gt; 1336=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_AARCH64_LDST64_AB=
S_LO12_NC:<br class=3D"gmail_msg">
&gt; 1337=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=
=3D"gmail_msg">
&gt; 1338<br class=3D"gmail_msg">
&gt; 1339=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br class=3D"gma=
il_msg">
&gt; 1340=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (=
_(&quot;relocation 0x%x is not implemented yet&quot;),<br class=3D"gmail_ms=
g">
&gt; 1341=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned int) ELF_R_TYPE (inf=
o));<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a11359e5e13469d0546cd5c03--

