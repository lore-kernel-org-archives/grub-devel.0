Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeS5C-0001fW-GX
	for mharc-grub-devel@gnu.org; Fri, 21 Aug 2009 07:14:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeS5A-0001ex-Ug
	for grub-devel@gnu.org; Fri, 21 Aug 2009 07:14:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeS59-0001eD-NE
	for grub-devel@gnu.org; Fri, 21 Aug 2009 07:14:56 -0400
Received: from [199.232.76.173] (port=51960 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeS58-0001eA-4P
	for grub-devel@gnu.org; Fri, 21 Aug 2009 07:14:54 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:57331)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MeS57-0004Cp-N9
	for grub-devel@gnu.org; Fri, 21 Aug 2009 07:14:53 -0400
Received: by fg-out-1718.google.com with SMTP id l26so150217fgb.7
	for <grub-devel@gnu.org>; Fri, 21 Aug 2009 04:14:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=iEsj/6Mv1kHt5peVu4mRs3PjXc4qAQ0Jjme31hVW92c=;
	b=xzXLLwVc/fiU/SkyygSzamFwHh4bo8jAtbF0NYA0pZQDKcQcKYIIm8mQuUAUrVrF6R
	Z7K8MVfLLsWOAoVEX9xS+Es2IxknnP1KhBp4jJmruC+K22hjot1dT+uMrs24qiHYuNO8
	BOjT1gM6D4AR8Lw563eue4c4sqpFdYuoKC2sY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=GUBO+YWbKQ0j/d/h9hmpbPHL9BeYP1KC6B1hGer1o6XZnxVA+eU4j/4juPoK1E4Eni
	u5HOkgazeO0JqaOaSxiXYQSY4U83qokh7HS1lJEEeclM57U1m0Jld31RXn7b8XhHUC75
	mdYbdHoD5ZHBmKJtd5xU4gByLzwm5vqxcICAs=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.211.38 with SMTP id j38mr772711fgg.26.1250853291662; Fri, 
	21 Aug 2009 04:14:51 -0700 (PDT)
In-Reply-To: <d7ead6de0908201545t5f2b9e8dg4053404f36d101ef@mail.gmail.com>
References: <1244022215.3429.17.camel@fz.local> <1244062540.20653.11.camel@mj>
	<1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
	<d7ead6de0908201545t5f2b9e8dg4053404f36d101ef@mail.gmail.com>
Date: Fri, 21 Aug 2009 13:14:51 +0200
X-Google-Sender-Auth: 3c804977b91bee7f
Message-ID: <a5d587fb0908210414v6149f71eha9e7532f12027be@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Fri, 21 Aug 2009 11:14:57 -0000

2009/8/21 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Fri, Aug 21, 2009 at 12:18 AM, Pavel Roskin<proski@gnu.org> wrote:
>> On Wed, 2009-08-19 at 17:18 +0200, Robert Millan wrote:
>>
>>> The eye candy is nice but not so important. =C2=A0For me, gfxterm shoul=
d be
>>> default on platforms where it's available, because it implements UTF-8,
>>> which is necessary to support l10n.
>>
>> Fine with me. =C2=A0 Just please don't rely on existence of modules.
> gfxterm is currently slow and may account for sluggish user experience
> (just type lsmod in qemu with grub-mkrescue image in gfxterm mode). I
> have few patches to optimise it a bit. (like faster font blitting)

Slow performance in qemu should not be deciding factor for features
that are enabled in release binaries.

However, displaying some logo in graphics mode so that people realize
they are in fact seeing graphics might help.

Thanks

Michal


