Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N90da-0003CI-33
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 13:12:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N90dY-0003Bh-UV
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:12:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N90dU-00039b-6I
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:12:44 -0500
Received: from [199.232.76.173] (port=54888 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N90dT-00039V-UW
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:12:39 -0500
Received: from mail-iw0-f174.google.com ([209.85.223.174]:48139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N90dT-0005JN-Lb
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:12:39 -0500
Received: by iwn4 with SMTP id 4so2661424iwn.14
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 10:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=UZI1vkJOiMuGmDMlht7awDaGiZROYV6IPC5nivoijk4=;
	b=QtfyMVQKeIlp1y9+PNERcDEa9bfTkSpU37lhX5peKSsOZ2lwZqCrm/t1cElQIwECu5
	6qh5bscPHg/Gn17i+wx8hZQzVCl02KJiHEZPl5m8GlYja8RxJejAp0LDHL9PDYqJD7zT
	p7gB+KHPmqgfq4KVX1EorvAztMKAO2bzVVnSo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=HHTxpQAqviwcK1bSLIeUE9EbOEKCYld+Q3kX2o3L9QDUpGjq46Ry7zyCgr6urmWP0m
	HTWqPLmd6vVarh6EQO+fmLvi0whbbPL1mW3EjubpGnZ0BGX2/6ZQIwQWl0P8jwBKS5M+
	EPimHN6yiArGpNKU9Bckyjgzaa+0W31rCLLRs=
MIME-Version: 1.0
Received: by 10.231.83.75 with SMTP id e11mr677671ibl.11.1258135958488; Fri, 
	13 Nov 2009 10:12:38 -0800 (PST)
In-Reply-To: <e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
Date: Sat, 14 Nov 2009 02:12:38 +0800
Message-ID: <ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Nov 2009 18:12:45 -0000

On Fri, Nov 13, 2009 at 11:34 PM, Roman Shaposhnik <roman@shaposhnik.org> wrote:
> A scripting language that is actively maintained and used for writing extensions
> to GRUB. My original understanding was that Lua would fit this description,
> now it seems that it was more like an odd experiment in GRUB trunk.
>
> IOW, at the moment -- if I need to script GRUB my only portable choice would be,
> unfortunately, its internal shell. With the current state of things I
> can't rely on
> Lua always being there for me.

Hi,

I like the LUA language, actually It's me who add it in the first
place. Some of  the purpose is detection of OS items at runtime, and
interaction with graphic menu system.  And honestly, I'm not happy
with it being removed from main repository as this make it harder to
maintain.

But no worry, I've created a fork project BURG that contains some
brand-new features, the LUA engine will be added back soon.

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


