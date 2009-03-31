Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoXCD-0006V2-DA
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2009 02:11:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoXCB-0006TR-IT
	for grub-devel@gnu.org; Tue, 31 Mar 2009 02:11:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoXC6-0006Ne-Vs
	for grub-devel@gnu.org; Tue, 31 Mar 2009 02:11:35 -0400
Received: from [199.232.76.173] (port=41166 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoXC6-0006NV-Rh
	for grub-devel@gnu.org; Tue, 31 Mar 2009 02:11:30 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:50661)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LoXC6-0001FD-9w
	for grub-devel@gnu.org; Tue, 31 Mar 2009 02:11:30 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1559222tia.10
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 23:11:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=lsVC20IQZXVaHwmnN0GeNfWyZAf8GD6+H7nN8vbRO3c=;
	b=AqEUFM210l1nvsqOa76Bs2BFG4UDBXJqZKJ/nkRI9v/EXQEPS/+Dr6SHd/CAfvhABX
	GTTvaZ1sCB95t+c3Qr8ap34EGRO3UV0g1guRLHtk8XJTDErq9r0A1HGhGESFxLkFSe2w
	+fGIwitWdkj6l3EpJ6HZet3/fwH3eBxJmM7n8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=tB2aL25NHNAVnMx85XE+V3p0QkFxF9jj2GWN02r1XwsqCGRKAXfp+GPFuyUv2ZPqev
	c9FVbRDuiFwbFrXyfbmDrqSDc37nnmK098csJ/IkjqbEf4fYTJVdmPrW788r0tzVkKvu
	DGRkYlaEiLyZmVJ2y5Nie5r3yRR58rAisxsb0=
MIME-Version: 1.0
Received: by 10.110.11.4 with SMTP id 4mr1458000tik.14.1238479888614; Mon, 30 
	Mar 2009 23:11:28 -0700 (PDT)
In-Reply-To: <20090330130422.00e24705@gibibit.com>
References: <ca0f59980903290225u784b2421u5a50a9822ae27c7d@mail.gmail.com>
	<200903292051.07210.okuji@enbug.org>
	<ca0f59980903290509i9747a8q392c66edcfef3c9f@mail.gmail.com>
	<200903292210.34870.okuji@enbug.org>
	<20090330130422.00e24705@gibibit.com>
Date: Tue, 31 Mar 2009 14:11:28 +0800
Message-ID: <ca0f59980903302311u25c7b8c9kc1b7d0108a8a9fa9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Tue, 31 Mar 2009 06:11:35 -0000

On Tue, Mar 31, 2009 at 4:04 AM, Colin D Bennett <colin@gibibit.com> wrote:
> About the fancy menu support, I hope to pursue getting it finally
> committed soon; I just need to synchronize my graphical menu patch set
> with the current GRUB codebase. =A0I have just been extremely busy until
> now, but I expect to get this done in the near future.

Oh, that would be nice.

> The current GRUB scripting engine is OK for basic configuration, and no
> other scripting support is really required for the fancy menu.
>
> However, I still like the idea of additionally supporting a tiny but
> powerful general-purpose scripting language such as Lua (~100 KB),
> Lisp/Scheme (? KB), or ECMAScript (? KB) to allow graphical menu
> enhancements by themes.
>
> For instance, in only a screenful of Lua code (and me never having
> written Lua before) I created an animated background for the menu.
> Certainly there are many other purposes as well that a general purpose
> scripting language could support.
>
> Perhaps later, after the graphical menu support is integrated into
> GRUB, we can explore adding scripting language support.

You're right, LUA is compact yet still powerful, it's quite suitable
for our purpose. If it's fine with other developers, I can start
working on it. Oh btw, is the license compatible ?

--=20
Bean


