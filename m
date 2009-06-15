Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGJzD-0002RJ-Vx
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 17:45:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGJzB-0002Qe-NR
	for grub-devel@gnu.org; Mon, 15 Jun 2009 17:45:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGJz6-0002QP-Qg
	for grub-devel@gnu.org; Mon, 15 Jun 2009 17:45:00 -0400
Received: from [199.232.76.173] (port=57066 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGJz6-0002QM-LX
	for grub-devel@gnu.org; Mon, 15 Jun 2009 17:44:56 -0400
Received: from mail-ew0-f224.google.com ([209.85.219.224]:60204)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1MGJz6-0004bn-8l
	for grub-devel@gnu.org; Mon, 15 Jun 2009 17:44:56 -0400
Received: by ewy24 with SMTP id 24so1483829ewy.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 14:44:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JcoKi708JMMm0hgVsSatcgIN2Vw8fd9tMhc0O6Q38ZM=;
	b=mIVy4m6U8inaWbnzl1tZ8U9Pfi7R7fcZp+ZWuuz/qsnUUAH1nevS3JWdbDXCo5FC1z
	RiYAFbyz/Sv/WL04M6qFKSspA3lZobhKoeKgpgQye2JPdfWdp6RQYx6q78DMK85aULQB
	7lH4wlKdKD7suJWxI62Im0u714X+0YtdWT03w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kU98ZiUtstk1bQRCLjD2xNraif3Z5Kd6mhOunh05IZE2JvG9vJKUnDl8Etq8DHSi5I
	rcCEdst0lL8cd3O8Nm8lrn7t9wfn2Ow2v0tTjxvPt3uOU0P0wkHVUJMuYzVLdXgQLUl9
	ohCxwtJsgVVUwcJN1Fks1pIRQ7+tHaZpSYV3Q=
MIME-Version: 1.0
Received: by 10.210.125.7 with SMTP id x7mr8801262ebc.45.1245102295469; Mon, 
	15 Jun 2009 14:44:55 -0700 (PDT)
In-Reply-To: <d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
	<d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
Date: Tue, 16 Jun 2009 00:44:55 +0300
Message-ID: <fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: how to boot Xen Dom0 in Grub2 SVN trunk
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
X-List-Received-Date: Mon, 15 Jun 2009 21:45:02 -0000

Thank you for quick response, Vladimir.

I just applied patch to grub2-r2322 and trying to build new grub2 image.

It compiles fine on i386 platformbut ./configure script on amd64
platform and MacOS X gets error message.
Here is a part of terminal screen from MacOS X:
====
...
checking for nm... nm
checking whether optimization for size works... yes
checking whether -falign-loops works... yes
checking whether our target compiler is apple cc... yes
checking for objconv... objconv
-nostdlib -static -Wl,-preload -Wl,-segalign,20 -Wl,-image_base,
checking for command to convert module to ELF format...
checking whether `gcc' generates calls to `__enable_execute_stack()'... no
checking whether `gcc' accepts `-fstack-protector'... yes
checking whether `gcc' accepts `-mstack-arg-probe'... yes
checking whether target compiler is working... no
configure: error: cannot compile for the target
====

Anyway I'm installing now 32bit linux and will report you results soon.

Vladimir, I case of successful Xen Dom0 boot I intend to repeat my
Xserve Xen Dom0 tests.
I tried two weeks ago to boot Xen Unstable Dom0 on EFI Xserve using
one of the multiboot patches from May 3rd posted here.

Is the any fresh patches that I  might to try?

Thank you in advance.

On Mon, Jun 15, 2009 at 11:05 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> xen 3.3 has a bug which results in this behaviour. Either use xen 3.4
> or try attached dirty workaround for grub2


