Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jmsfv-0004rk-8L
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 11:38:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jmsfu-0004qO-0N
	for grub-devel@gnu.org; Fri, 18 Apr 2008 11:38:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jmsfs-0004pF-Jd
	for grub-devel@gnu.org; Fri, 18 Apr 2008 11:38:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jmsfs-0004p4-Fc
	for grub-devel@gnu.org; Fri, 18 Apr 2008 11:38:52 -0400
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jmsfs-0002yo-El
	for grub-devel@gnu.org; Fri, 18 Apr 2008 11:38:52 -0400
Received: by ti-out-0910.google.com with SMTP id a20so105948tia.10
	for <grub-devel@gnu.org>; Fri, 18 Apr 2008 08:38:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=O5Ann4tfEJjql11OL6JFDZei72UJ5zjNRf0mvXns0fY=;
	b=H/0/mbH6+2U3DgsgogmeNtM9T0IDzoKbdUawX/0rDlgGfh9JaPajqE9bIH9fpFfGuooI8szKHZrr96fI/gDA3JrFWjHQO7YjZrdOIUiHEyNbho4uQfQmmTSJ0X4R9GmargPCDbHAHxZh9db05ZRomp/8AbJXQvafXyD7338cZjQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ECTYk7HeAHvg8BWXzIDOnOWVxlpJ+AnBFMymswXyCyErqg8bh9W8eymBOKldwB7hcApfgDCI5jH+VFSXM80Ap2oMS1qK2LjgODoGg4JqYsJwvTwspML+LekliQWzgxOxhmph7CAYNMA7p3c8nHbqBihIyoM415+4+XMG5BP/OYw=
Received: by 10.110.42.13 with SMTP id p13mr288025tip.19.1208533128216;
	Fri, 18 Apr 2008 08:38:48 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Fri, 18 Apr 2008 08:38:48 -0700 (PDT)
Message-ID: <ca0f59980804180838g5d25c9a1p59ba598729819a24@mail.gmail.com>
Date: Fri, 18 Apr 2008 23:38:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1208531803.12403.13.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1208212240.3971.48.camel@localhost.localdomain>
	<20080415133805.GG21548@thorin>
	<1208433201.770.43.camel@localhost.localdomain>
	<20080417201107.GB13794@thorin>
	<20080417222114.reel0vq6f40gsskc@webmail.spamcop.net>
	<20080418113259.GD26239@thorin> <20080418121356.GA27967@thorin>
	<1208531803.12403.13.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make gdb debugging a bit less painful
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
X-List-Received-Date: Fri, 18 Apr 2008 15:38:54 -0000

On Fri, Apr 18, 2008 at 11:16 PM, Pavel Roskin <proski@gnu.org> wrote:
>
>  On Fri, 2008-04-18 at 14:13 +0200, Robert Millan wrote:
>
> > On Fri, Apr 18, 2008 at 01:32:59PM +0200, Robert Millan wrote:
>  > > -   jmp EXT_C(cmain)
>  > > +   jmp EXT_C(grub_main)
>  >
>  > Or maybe that should be a "call" instead..
>
>  Only if there is any chance of return, and we can handle it.
>
>  "exit" in open firmware based systems would probably mean returning
>  control to open firmware.
>
>  By the way, it would be nice to have "exit" in both grub for PC and
>  grub-emu, and not only in the rescue mode.  "exit" on PC means returning
>  control to BIOS so it can try another boot device.  "exit" in grub-emu
>  means exit, of course.  I have to use "reboot" now (which should not
>  exit, but rather restart grub-emu, if it belongs to grub-emu at all) or
>  "rescue" followed by "exit".

Hi,

The would be nice, but we don't know if grub has overwritten the
memory occupied by the original boot environment, so exit might have
unexpected result.

-- 
Bean


