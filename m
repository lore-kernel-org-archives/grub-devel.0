Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 494B1C369AB
	for <grub-devel@archiver.kernel.org>; Thu, 24 Apr 2025 10:44:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7u3w-0004Mn-FH; Thu, 24 Apr 2025 06:44:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1u7u3p-0004Gw-Gn
 for grub-devel@gnu.org; Thu, 24 Apr 2025 06:44:07 -0400
Received: from kabab.cs.huji.ac.il ([132.65.116.210])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1u7u3k-00006K-EB
 for grub-devel@gnu.org; Thu, 24 Apr 2025 06:44:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cs.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
 bh=uLXh46urFYn85Wcs711K3JSZaWAn90cNH/sRwKopWuo=; 
 b=hinU84r9fIbjDMPiZUGwtJ9FOQ6FZjTcvHown1AnSLtV83lI9r/mqesMVO8BBWfM2R716RDQFIc+jM0Hjboc5+9IgIR9gsMkVZgDg3iL6yjOIT62ywLqUTphrP5FodJsoShj8hV1oc7/YPxteqdTbTPYMuAHnF0M76kLcfHbBJGv8volM+aqiVeeUkmsSgl0/6b3alJByqyv3umqhIS7QFwe8GMJUPIf0MZmxBWBDyPv6exPCnLbyGAis7IL6BtfhObzBvtCDdDCi/jB2qYbxKMmqrsYnIuoSBOUWryqWW0u6zydXcdoN5FxD2SkBfYOWFxYWA24c3r1oQost1is/w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cse.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
 bh=uLXh46urFYn85Wcs711K3JSZaWAn90cNH/sRwKopWuo=; 
 b=y3eR7tT8vYvalfWfpJ4lQ5Pbhun0vpVjeRJU581K00tOKfWxYlBdytqIMu2V3FM38Rhc6v9YD3hvXFTNSZfviGEhvCPUgvebtMhQ8Jf2n8fbNLClR5tRPSe/nyij5m1AKz+JJ+MqDyR2Ulyo8K5dGt6f/xdPsxXKhnrNjn9c2vmCR+SkuULYAuXFiZjC/Ag/aVBO3Sr19fUW3h2AILgIzRA8y7xrSDkq6MS0OKzuwXuyoxr32w1wf1DimBo7zpudKCcx3QnttpHAsPVXsJnVbcVIr8790hujsqC3ZDoxh8RS7/n8EVwoHsnsdEraEHMSSGbEWWsTl4Bd8tfiuFpM/g==;
Received: from e-14.cs.huji.ac.il
 ([132.65.116.46] helo=outmail.cs.huji.ac.il ident=exim)
 by kabab.cs.huji.ac.il with esmtp id 1u7u3L-00008g-1i
 for grub-devel@gnu.org; Thu, 24 Apr 2025 13:43:35 +0300
Received: from [209.85.208.53] (helo=mail-ed1-f53.google.com)
 by outmail.cs.huji.ac.il with esmtpsa id 1u7u3K-0000000010y-4Awf
 for grub-devel@gnu.org; Thu, 24 Apr 2025 13:43:35 +0300
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-5e5bc066283so1551997a12.0
 for <grub-devel@gnu.org>; Thu, 24 Apr 2025 03:43:34 -0700 (PDT)
X-Gm-Message-State: AOJu0YwaKAVEHKYxpE54fJd8s+4pg1Ka9HLGaD7EgbhxwN6P38VBFgLR
 QvThcQ+RgA57VXK1xLP1JA+EJxmBI6ZZjUM8a2kvDt7wYqArMNslztCRYF4jAg54KghEbM9HuwL
 TlTN2icm20OeWOdl0Wj/r94GkZQD+X1ud+Ogq
X-Google-Smtp-Source: AGHT+IEciHeyJz/hlNBcXOSCnSRkZ16LDIin9t5K/pen9PoFYG5fhnbG4zcVx0RkBQ3zXuDoZUsRdV6iJaTazsLXdd8=
X-Received: by 2002:a17:907:78b:b0:acb:3a0d:8a82 with SMTP id
 a640c23a62f3a-ace572a2e06mr224413666b.32.1745491414110; Thu, 24 Apr 2025
 03:43:34 -0700 (PDT)
MIME-Version: 1.0
References: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
 <CAEaD8JMoZn3osttQOvaN=ix8dG9ZYP9BFWgyuAa1mvOQyEcWEA@mail.gmail.com>
In-Reply-To: <CAEaD8JMoZn3osttQOvaN=ix8dG9ZYP9BFWgyuAa1mvOQyEcWEA@mail.gmail.com>
From: Yair Yarom <irush@cs.huji.ac.il>
Date: Thu, 24 Apr 2025 13:43:21 +0300
X-Gmail-Original-Message-ID: <CAAHNG4YVvEKCCAGHTJJm16d2jk0z4gS9vFwCHJbpfnhZrUXwgg@mail.gmail.com>
X-Gm-Features: ATxdqUGuMdKC4dNEsPZU5VBNYX0W1pL6cBKSRtXsIaS8HcBkvcqto-2pfrXeIGs
Message-ID: <CAAHNG4YVvEKCCAGHTJJm16d2jk0z4gS9vFwCHJbpfnhZrUXwgg@mail.gmail.com>
Subject: Re: Testing for specific PCI devices
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: none client-ip=132.65.116.210; envelope-from=irush@cs.huji.ac.il;
 helo=kabab.cs.huji.ac.il
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============5975679496330411251=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5975679496330411251==
Content-Type: multipart/alternative; boundary="000000000000b28669063383e3ec"

--000000000000b28669063383e3ec
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Sure, I've uploaded my changes to github:
https://github.com/irush-cs/grub/tree/irush/testpci

Generally, this is a 'testpci' command that accepts one or more PCI device
IDs in the form "xxxx:yyyy" as arguments, or reads lines from a file given
by the --file parameter, and returns true if one or more of those PCI
devices is present, and false otherwise.

Thanks,
    Yair.



On Wed, 23 Apr 2025 at 18:13, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Hello. Such a functionality would be beneficial for GRUB. For more detail=
s
> I'd have to see at least the proposed interface if not the actual patches
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Le mer. 23 avr. 2025, 11:56, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9cri=
t :
>
>> Hi,
>>
>> We have a netboot environment, and for some machines we need to add
>> different kernel parameters (or different initrd) according to specific
>> devices - usually network devices, iommu, etc. things that cannot be tun=
ed
>> after the kernel is up.
>>
>> For this we developed a 'testpci' grub command that can be used as an
>> 'if' condition test. Is this of any interest to the community? I'm not s=
ure
>> what's the proper method for sending such ideas/patches.
>>
>> Regards,
>>     Yair.
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b28669063383e3ec
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>Hi,</div><div><br></div><div>Sure, I=
&#39;ve uploaded my changes to github:<br></div><div><a href=3D"https://git=
hub.com/irush-cs/grub/tree/irush/testpci">https://github.com/irush-cs/grub/=
tree/irush/testpci</a></div><div><br></div><div>Generally, this is a &#39;t=
estpci&#39; command that accepts one or more PCI device IDs in the form &qu=
ot;xxxx:yyyy&quot; as arguments, or reads lines from a file given by the --=
file parameter, and returns true if one or more of those PCI devices is pre=
sent, and false otherwise.</div><div><br></div><div>Thanks,</div><div>=C2=
=A0=C2=A0=C2=A0 Yair.</div><div><br></div><br></div><br><div class=3D"gmail=
_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed,=
 23 Apr 2025 at 18:13, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D=
"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>Hello. S=
uch a functionality would be beneficial for GRUB. For more details I&#39;d =
have to see at least the proposed interface if not the actual patches</div>=
<div><br></div><div>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></d=
iv></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_att=
r">Le mer. 23 avr. 2025, 11:56, Yair Yarom &lt;<a href=3D"mailto:irush@cs.h=
uji.ac.il" target=3D"_blank">irush@cs.huji.ac.il</a>&gt; a =C3=A9crit=C2=A0=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.=
8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"lt=
r"><div>Hi,</div><div><br></div><div>We have a netboot environment, and for=
 some machines we need to add different kernel parameters (or different ini=
trd) according to specific devices - usually network devices, iommu, etc. t=
hings that cannot be tuned after the kernel is up.<br></div><div><br></div>=
<div>For this we developed a &#39;testpci&#39; grub command that can be use=
d as an &#39;if&#39; condition test. Is this of any interest to the communi=
ty? I&#39;m not sure what&#39;s the proper method for sending such ideas/pa=
tches.</div><div><br></div><div>Regards,</div><div>=C2=A0=C2=A0=C2=A0 Yair.=
</div><div><br></div><br></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><div><br clear=3D"all"></div></div>

--000000000000b28669063383e3ec--


--===============5975679496330411251==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5975679496330411251==--

