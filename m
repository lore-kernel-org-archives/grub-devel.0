Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1zA0-000324-4E
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2019 14:58:32 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h1z9x-00031t-SR
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:58:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h1z9w-0006rK-Oy
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:58:29 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51727)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h1z9w-0006qC-Ck
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:58:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56582 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000496AbfCGT6Z convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Thu, 7 Mar 2019 20:58:25 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 7 Mar 2019 20:58:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] Add new MSR modules (rdmsr/wrmsr)
Message-ID: <20190307195821.6ufrwnt5dwtwv2tx@tomti.i.net-space.pl>
References: <20190301171742.17396-1-jesusdf@gmail.com>
	<20190301171742.17396-2-jesusdf@gmail.com>
	<20190305110950.pnyso3klj2tkyrph@tomti.i.net-space.pl>
	<5d8f9309-5ea6-4cdc-5105-ea3aedbc348b@gmail.com>
	<20190306103246.pkamttlk5gbsqcxv@tomti.i.net-space.pl>
	<CAPo7o_5d2rsb13+iVopwtcZJGYWK1uHzJn21_ece747Jw56Qzw@mail.gmail.com>
	<20190306143057.gkthocy5t6ojbzks@tomti.i.net-space.pl>
	<a6ffa3f8-a95d-b944-527d-b012614694c7@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <a6ffa3f8-a95d-b944-527d-b012614694c7@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 07 Mar 2019 19:58:30 -0000

On Thu, Mar 07, 2019 at 07:05:20PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:

[...]

> I've sorted out the MSR support check, but I'm struggling a bit with

Great!

> handling the exception.

Yeah, this can be difficult.

> I've read the Intel SDM and other docs, and I think I understand the
> reason why the system reboots: when the rdmsr or wrmsr access a
> restricted area, a general protection exception is raised; and becaus=
e
> there's no interrupt 13 (GP#) handler installed, it double faults and
> then triple faults, resulting in a cpu halt and motherboard reboot.
>
> The linux kernel uses the following function to read and write to the=
 msr:
>
> https://elixir.bootlin.com/linux/latest/source/arch/x86/include/asm/m=
sr.h#L137
>
> If I understood it correctly, it uses some gcc syntax to setup the
> handler of an exception in a different section, but I think that it
> relies on the IDT that the linux kernel has already installed, so I
> can't use that code.
>
> https://github.com/torvalds/linux/blob/master/Documentation/x86/excep=
tion-tables.txt
>
> Apart from setting up the IDT, I've found the opcodes CLI and STI, bu=
t
> I'm quite sure that trying to use them to ignore the interrupt is a d=
ead
> end.
>
> I've looked around in the grub code and there are only a few files th=
at
> reference CLI, STI, LIDT or IRET, mainly the code that makes a stage
> change.
> I also found that the file grub-core/commands/i386/pc/drivemap.c sets=
 up
> a int13h trap to handle the disk mappings.
>
> Since I'm not very familiar with this area (and maybe I'm
> overcomplicating it), it seems that the approach of handling the
> exception could take a lot more effort than the whole module itself.
>
> Now, the questions I have are about what direction I should take:
>
> - Do I really need to make a custom handler (something like drivemap.=
c
> does), or is there any simpler way?
>
> - I assume that I'm not the first one to need to handle a general
> protection exception in grub, but I couldn't find any example in othe=
r
> modules/commands. Any reference would be appreciated.

I think that we should have generic #GP handler which catches general
protection faults.

> - And from a practical point of view, in case that I need to setup a
> custom handler for this, is it mandatory to ship the patch with it or
> could it be added later (maybe adding a TODO now)?

I can accept this patch series without #GP handler if:
  - you add warning to the GRUB doc that #GP for rdmsr/wrmsr are not
    handled and system reboots; so, potential users have to be careful
    using these modules,
  - you add TODO notice to the code saying that generic #GP handling
    should be added to the GRUB code,
  - you promise me that at some point, let's say after GRUB release,
    you will try to implement generic #GP handler.

Is this acceptable for you?

Daniel

