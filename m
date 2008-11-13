Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L0QeI-00038t-U8
	for mharc-grub-devel@gnu.org; Wed, 12 Nov 2008 20:05:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L0QeH-000375-81
	for grub-devel@gnu.org; Wed, 12 Nov 2008 20:05:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L0QeF-00034i-KA
	for grub-devel@gnu.org; Wed, 12 Nov 2008 20:05:27 -0500
Received: from [199.232.76.173] (port=35636 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L0QeF-00034W-GB
	for grub-devel@gnu.org; Wed, 12 Nov 2008 20:05:27 -0500
Received: from fk-out-0910.google.com ([209.85.128.188]:59417)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gregg.drwho8@gmail.com>) id 1L0QeE-0002Ir-ON
	for grub-devel@gnu.org; Wed, 12 Nov 2008 20:05:27 -0500
Received: by fk-out-0910.google.com with SMTP id 18so701744fkq.10
	for <grub-devel@gnu.org>; Wed, 12 Nov 2008 17:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=YVHzLSAVBmF3LbjzYzPSMrshMZHOA5dJ34Pqyp5QSH4=;
	b=tV8fZ10PWO+D696dzp+nQtXFPlYrgkCIDiiVKxRDzaBYNIqZX55E/rcPkUQaI+Ihho
	EzYOdtgVJ6ksWYJ8tQrkOI60JrWkrEIePewtTnQFT5NwA/mktvC6JdwhdHu6/du309/S
	epwXdODD+FvIRxoAnsmNlDJj6ib/Ul6a/tPHc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=IYlNmqRm6q9GCgVUysRJKb1+baY1ZvO+z9UenPuyyAOboydBzOhy3AdwJvFb59QTJO
	HaqNPYBMkj7PlOZC1sB3kguSYx2bpOJVRlAiISU1kOMKLk1s3cKLDfbLNeCYnd+qn70O
	C8dmAXVB3jP1K8twkfTE4ZWIPLsI7MovAxeNA=
Received: by 10.187.183.7 with SMTP id k7mr3276377fap.43.1226538324580;
	Wed, 12 Nov 2008 17:05:24 -0800 (PST)
Received: by 10.187.201.7 with HTTP; Wed, 12 Nov 2008 17:05:24 -0800 (PST)
Message-ID: <18d205ed0811121705g3375f1f5i9d1884ff3b47bc38@mail.gmail.com>
Date: Wed, 12 Nov 2008 20:05:24 -0500
From: "Gregg Levine" <gregg.drwho8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20081112075726.GA24075@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <30AC019EF05045F0AD1A52918F8BFC7A@who8>
	<20081112075726.GA24075@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.elf? As in "How do I create that?"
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
X-List-Received-Date: Thu, 13 Nov 2008 01:05:29 -0000

On Wed, Nov 12, 2008 at 2:57 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Nov 12, 2008 at 12:20:01AM -0500, Gregg C Levine wrote:
>> Hello!
>> I just managed to download the current subversion contents of what everyone
>> is working on. The Grub2 trunk built perfectly, and with no complaints.
>>
>> On the CoreBoot list there is news that the payloads of libpayload for
>> example can be booted via Grub2, and indeed an example is given. It shows
>> the booting of Grub2 booting this payload. It also shows the sequence of
>> events to boot grub.elf via the command line for Grub-Legacy.
>>
>> So, "How do I create that?".
>
> Already replied on coreboot list :-)
>
>> Of course I can cross post this to the help list if it is more appropriate.
>
> Crossing grub-devel with other lists doesn't generally work well.  People tend
> to complain that they can't post since they haven't subscribed.
>
> --
> Robert Millan

Hello!
You did reply on the coreboot list, however I am still working out how
to build the grub.elf kernel.

First I need to know how to translate the kernel.img file into
kernel.elf since there is a kernel.img file but not a kernel.elf one.

-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature was once found posting rude
 messages in English in the Moscow subway."


