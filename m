Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88955C3ABAC
	for <grub-devel@archiver.kernel.org>; Tue,  6 May 2025 14:35:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uCJO9-0006JA-VJ; Tue, 06 May 2025 10:35:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1uCJO6-0006Gu-2R
 for grub-devel@gnu.org; Tue, 06 May 2025 10:35:14 -0400
Received: from kabab.cs.huji.ac.il ([132.65.116.210])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1uCJO2-0000pC-MC
 for grub-devel@gnu.org; Tue, 06 May 2025 10:35:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cs.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
 bh=074ThecV2zpOFdOeLozzmEs3334CKGMDKZZAWRHAWAM=; 
 b=2yAhlr9YLIiWlyIBxUe58BN6vYBxgMiMKWhI/3aUdlLGDTX+FhAATPawKMK1Yd0J6qn7MNMaIdcVdFAVZ+E1hfbHXTkGDdgeBMOGcwRDCwZsldsSsxVFiwWrTxaQUw4vSvZtLY7XqwL1tUiVRhtsh3a9106kC7+2sBwj1NOjgxbdCuW/OcXBrhBxhdL0rVHSnMNr9vhpU31Hn2srF+Qu5JLikRzDM5j4+sMUkia8j46WmW7L6frUF3acFGRlQgvCCHIgl3nNMbLNIXs6BAfTDlVw91mGScw/FREnVe+3VyGRODseREeKVNEUwvwOsQWtzJJusfINgWn+v0Ds3lLqfg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cse.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
 bh=074ThecV2zpOFdOeLozzmEs3334CKGMDKZZAWRHAWAM=; 
 b=YUV3ZwK3w/CTIWCBnaXVR1rpEpPaz9kifgOmuwmjKF5rXKCaJ7jK7U67xX8MB6y9mBnOTHbhnI1cYSiNx7d7YU7pB7+61JQbJsHurrqtU0dvlBm8+GEASGvqH0tuAq1OpU9X1hRLa0Yq+wk5dmYZq77+2/0+nW0DePXC0hl2yk/OBh6aXZ+CXw0IkkEN9ZoJwq/cEQDH9PH/HqRF9k42kO29RtIQbZRWlNjHU0Z+Fp4NX3eoHJzZYsBMPu1H/BpdXLUMOtWKh/DeqqUkF2Kre9gQHYVnhcF4cgXTgywu81ns2JlwYV3pCbK0BKdzKkV/nAsUU7xMS/4iiiJqMkcQUA==;
Received: from e-14.cs.huji.ac.il
 ([132.65.116.46] helo=outmail.cs.huji.ac.il ident=exim)
 by kabab.cs.huji.ac.il with esmtp id 1uCJNf-000PeI-15
 for grub-devel@gnu.org; Tue, 06 May 2025 17:34:47 +0300
Received: from [209.85.208.43] (helo=mail-ed1-f43.google.com)
 by outmail.cs.huji.ac.il with esmtpsa id 1uCJNd-00000000PtZ-2KoT
 for grub-devel@gnu.org; Tue, 06 May 2025 17:34:46 +0300
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-5f624291db6so8683714a12.3
 for <grub-devel@gnu.org>; Tue, 06 May 2025 07:34:46 -0700 (PDT)
X-Gm-Message-State: AOJu0YwcSU1QxVaksqm7OszVlTCg3I2b1VOJzBIOaSs/0v1tjmd5UWR5
 78TQ1soJkFd/0kZMCDK1hsn5t+mZy2stQ/no4pMIJ4cQ9VUuM59kkyq0EHzCzgrUQSJox063VMe
 p1Qw9FjJKXhLDH1L6BpCvAanktqQxnID/6F+F
X-Google-Smtp-Source: AGHT+IEfY0+gMFx17OoFENjlvL/tQAMr2j3tzna5UGNjzM/nzJjs4FmscABB1G76IFC/r17iD3kvgPf3KHMXq0nvWs4=
X-Received: by 2002:a05:6402:268c:b0:5fb:3ca1:fb3e with SMTP id
 4fb4d7f45d1cf-5fb3ca1fce9mr4414074a12.2.1746542086186; Tue, 06 May 2025
 07:34:46 -0700 (PDT)
MIME-Version: 1.0
References: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
 <CAEaD8JMoZn3osttQOvaN=ix8dG9ZYP9BFWgyuAa1mvOQyEcWEA@mail.gmail.com>
 <CAAHNG4YVvEKCCAGHTJJm16d2jk0z4gS9vFwCHJbpfnhZrUXwgg@mail.gmail.com>
 <CAEaD8JOz2HZGrGzMbbP5Gnn-BRNVnNNX=sFYeg-bWmBBzvrU5g@mail.gmail.com>
In-Reply-To: <CAEaD8JOz2HZGrGzMbbP5Gnn-BRNVnNNX=sFYeg-bWmBBzvrU5g@mail.gmail.com>
From: Yair Yarom <irush@cs.huji.ac.il>
Date: Tue, 6 May 2025 17:34:34 +0300
X-Gmail-Original-Message-ID: <CAAHNG4ZYet3OqLsmaL9G_uqsMrU+MyHn1OZvZJvfX2==Uy11Uw@mail.gmail.com>
X-Gm-Features: ATxdqUGy8bvjEZTlNT7OK9tzedpCaA54spoCKTW99x9ptFvlqemgzwsj9qI4IqU
Message-ID: <CAAHNG4ZYet3OqLsmaL9G_uqsMrU+MyHn1OZvZJvfX2==Uy11Uw@mail.gmail.com>
Subject: Re: Testing for specific PCI devices
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: none client-ip=132.65.116.210; envelope-from=irush@cs.huji.ac.il;
 helo=kabab.cs.huji.ac.il
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Content-Type: multipart/mixed; boundary="===============8956382446302510936=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8956382446302510936==
Content-Type: multipart/alternative; boundary="000000000000a2031b06347884f9"

--000000000000a2031b06347884f9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I've made the changes, but I'm inexperienced with git send or the policy
here. Should I send the patches as is (several commits for the fixes
above), or should I squash it, or commit per file, etc.

Thanks,

On Sat, 3 May 2025 at 17:01, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Generally looks ok but there are few comments like using err_t as a
> boolean with inverted semantics is unintuitive. Check for grub_malloc
> return value is completely missing. Goto is discouraged.
> Can you send using git send to the ML so it can be reviewed properly?
>
> Le jeu. 24 avr. 2025, 15:44, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9cri=
t :
>
>> Hi,
>>
>> Sure, I've uploaded my changes to github:
>> https://github.com/irush-cs/grub/tree/irush/testpci
>>
>> Generally, this is a 'testpci' command that accepts one or more PCI
>> device IDs in the form "xxxx:yyyy" as arguments, or reads lines from a f=
ile
>> given by the --file parameter, and returns true if one or more of those =
PCI
>> devices is present, and false otherwise.
>>
>> Thanks,
>>     Yair.
>>
>>
>>
>> On Wed, 23 Apr 2025 at 18:13, Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>> Hello. Such a functionality would be beneficial for GRUB. For more
>>> details I'd have to see at least the proposed interface if not the actu=
al
>>> patches
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>> Le mer. 23 avr. 2025, 11:56, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9c=
rit :
>>>
>>>> Hi,
>>>>
>>>> We have a netboot environment, and for some machines we need to add
>>>> different kernel parameters (or different initrd) according to specifi=
c
>>>> devices - usually network devices, iommu, etc. things that cannot be t=
uned
>>>> after the kernel is up.
>>>>
>>>> For this we developed a 'testpci' grub command that can be used as an
>>>> 'if' condition test. Is this of any interest to the community? I'm not=
 sure
>>>> what's the proper method for sending such ideas/patches.
>>>>
>>>> Regards,
>>>>     Yair.
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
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

--000000000000a2031b06347884f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div di=
r=3D"ltr"><div><br></div><div>I&#39;ve made the changes, but I&#39;m inexpe=
rienced with git send  or the policy here. Should I send the patches as is =
(several commits for the fixes above), or should I squash it, or commit per=
 file, etc.<br></div></div></div><div><br></div><div>Thanks,</div><div><br>=
</div><div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">On Sat, 3 May 2025 at 17:01, Vladimir &#39;phcoder&#39; Serbin=
enko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gma=
il.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex"><div dir=3D"auto"><div>Generally looks ok but there are few comments =
like using err_t as a boolean with inverted semantics is unintuitive. Check=
 for grub_malloc return value is completely missing. Goto is discouraged.</=
div><div dir=3D"auto">Can you send using git send to the ML so it can be re=
viewed properly?</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">Le jeu. 24 avr. 2025, 15:44, Yair Yarom &lt;<a href=
=3D"mailto:irush@cs.huji.ac.il" target=3D"_blank">irush@cs.huji.ac.il</a>&g=
t; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><div>Hi,</div><div><br></div><div>=
Sure, I&#39;ve uploaded my changes to github:<br></div><div><a href=3D"http=
s://github.com/irush-cs/grub/tree/irush/testpci" rel=3D"noreferrer" target=
=3D"_blank">https://github.com/irush-cs/grub/tree/irush/testpci</a></div><d=
iv><br></div><div>Generally, this is a &#39;testpci&#39; command that accep=
ts one or more PCI device IDs in the form &quot;xxxx:yyyy&quot; as argument=
s, or reads lines from a file given by the --file parameter, and returns tr=
ue if one or more of those PCI devices is present, and false otherwise.</di=
v><div><br></div><div>Thanks,</div><div>=C2=A0=C2=A0=C2=A0 Yair.</div><div>=
<br></div><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Wed, 23 Apr 2025 at 18:13, Vladimir &#39;phcoder&#39; Se=
rbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" rel=3D"noreferrer" target=
=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex"><div dir=3D"auto"><div>Hello. Such a functiona=
lity would be beneficial for GRUB. For more details I&#39;d have to see at =
least the proposed interface if not the actual patches</div><div><br></div>=
<div>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><d=
iv class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 23 a=
vr. 2025, 11:56, Yair Yarom &lt;<a href=3D"mailto:irush@cs.huji.ac.il" rel=
=3D"noreferrer" target=3D"_blank">irush@cs.huji.ac.il</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"ltr"><div>Hi,</div><div><br></div><div>We have a netboot environment, a=
nd for some machines we need to add different kernel parameters (or differe=
nt initrd) according to specific devices - usually network devices, iommu, =
etc. things that cannot be tuned after the kernel is up.<br></div><div><br>=
</div><div>For this we developed a &#39;testpci&#39; grub command that can =
be used as an &#39;if&#39; condition test. Is this of any interest to the c=
ommunity? I&#39;m not sure what&#39;s the proper method for sending such id=
eas/patches.</div><div><br></div><div>Regards,</div><div>=C2=A0=C2=A0=C2=A0=
 Yair.</div><div><br></div><br></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div><div><br clear=3D"all"></div></div>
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
</blockquote></div></div>
</div>
</div>
</div>

--000000000000a2031b06347884f9--


--===============8956382446302510936==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8956382446302510936==--

