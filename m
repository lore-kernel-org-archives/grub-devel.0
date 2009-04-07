Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LqzK5-00017o-AY
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 20:37:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LqzK2-00015w-84
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:37:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqzK0-00015k-T6
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:37:48 -0400
Received: from [199.232.76.173] (port=33761 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqzK0-00015h-OH
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:37:48 -0400
Received: from mail.nexedi.com ([91.121.25.85]:50320 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LqzK0-0000SK-BS
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:37:48 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id B354E3D9FE
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 02:37:45 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 7 Apr 2009 09:37:47 +0900
User-Agent: KMail/1.9.10
References: <200904041830.27016.okuji@enbug.org>
	<ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
	<ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
In-Reply-To: <ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904070937.47193.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: no commit allowed under discussion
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
X-List-Received-Date: Tue, 07 Apr 2009 00:37:50 -0000

On Tuesday 07 April 2009 01:43:17 Bean wrote:
> On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
> > On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org> 
wrote:
> >> I've undone r2063, since we're still discussing how to / not to split
> >> modules. Bean, you must respect teamwork. If you are unable to follow
> >> such a fundamental rule, I will have to disable your permission.
> >
> > Hi,
> >
> > I thought the previous mail is about replacing grub_printf with
> > grub_dprint, I'm ok with that. This patch has been in mail list for
> > sometime, it is essential to get a working display in intel macs.
>
> Hi,
>
> How about this patch ? The split is necessary as it introduces new
> command loadbios and fakebios that uses the fake_bios_data function,
> and it would be ugly to put them all inside linux.c.

Do you have any strong reason to make loadbios and fakebios separate? I think 
the overhead is negligible.

Regards,
Okuji


