Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFqWK-0005jD-B8
	for mharc-grub-devel@gnu.org; Tue, 31 Jul 2007 08:08:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFqWJ-0005eH-7R
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:08:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFqWI-0005bS-9h
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:08:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFqWI-0005b5-5Z
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:08:10 -0400
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IFqWH-00022a-MY
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:08:09 -0400
Received: by py-out-1112.google.com with SMTP id f31so3726425pyh
	for <grub-devel@gnu.org>; Tue, 31 Jul 2007 05:08:09 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fD56Wo2SKMsXMd6eOAGaA/t9JWJgp8LmeZua9MEFpEEZWqAQI7irh7bxx67rroDmH1h3/C0hUM4kJkjeWRDkTr0Jyf5RRpqCNri6eyRnBtZ3bpIQF8Lcknw4CHbGAVpRCO3xC3i/diXU8BDJqDVEP2f8wTIgQrsP75EyNBSpOdg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=cSzjJU/eLsPkvadVeGQAnK1Di8dIDEFxRMbjJAbU6N+mQ2EqaVOeFQ6DAe42ZtZDP08UZZ8Hq20GG9xdPKaeJ2WRMAP1BkG54Kvt49MkfjWmNU2ONHw8KREEbh7nax3hNGwsMWAk6ipSQtQqmBAuHRS9htU8NrkCZg3fkwiBiMc=
Received: by 10.65.211.16 with SMTP id n16mr10501490qbq.1185883688091;
	Tue, 31 Jul 2007 05:08:08 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Tue, 31 Jul 2007 05:08:08 -0700 (PDT)
Message-ID: <ca0f59980707310508t4f1a6cc9rba4d832b8fc76a0b@mail.gmail.com>
Date: Tue, 31 Jul 2007 20:08:08 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87tzrkg7bu.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070612162639.GA10829@ws3.vdp.com> <87abtohbsg.fsf@xs4all.nl>
	<20070728164413.GA13941@ws3.vdp.com> <874pjnhrya.fsf@xs4all.nl>
	<20070730041655.GA2258@ws3.vdp.com> <87myxegmuz.fsf@xs4all.nl>
	<20070730121823.GA5159@ws3.vdp.com> <87tzrkg7bu.fsf@xs4all.nl>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: NTFS file system driver (update 3)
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
X-List-Received-Date: Tue, 31 Jul 2007 12:08:11 -0000

On 7/31/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > On Mon, Jul 30, 2007 at 01:19:32PM +0200, Marco Gerards wrote:
> >> Can you pass it around inside one of the structs?  I understand that
> >> passing it around as parameter is not really nice.  The problem is
> >> that this might actually break other code, which I want to prevent.  I
> >> hope you see this might become a serious problem?
> >
> > Ok, I pass the hook around using parameter, please see if there is other
> > problem.
>
> It looks like you still use the read hook, as in you change the read
> hook of the disk, am I right?  With passing "it" around I meant some
> hook, not the disk-> hook.  Because this is more like a higher level
> function, using this in the filesystem has some problems like I will
> describe below.
>
> I noticed in your other email that you were playing with the blocklist
> command.  Did you check if the blocklist that is returned by the
> blocklist command is *exactly* as it is supposed to be?  So that no
> blocks are missing or added because of your code?
>
> My main problem is this...  You do not need a hook for this.  Can you
> please in detail describe what the hook is supposed to do?  The main
> reason why I ask about this is that you do not need the hook *at all*.
> It makes the code very hard to understand and I am, as you noticed,
> afraid that it might break the blocklist feature.
>
> If you need a block number for certain data, you can better make a
> function to calculate the block number somehow.  Or store it, or
> whatever.  I am sure you would use something like this if there was no
> hook, so can't you just pretend that this hook does not exist?
>
> If something is not clear yet, feel free to ask me.  My problem is
> that I can not fully understand the code yet.  But if you show me
> where to look and tell me what certain things do, I am certainly
> willing to invest some time in this.

I believe disk hook is ok, as in grub_fshelp_read_file:

if (blknr)
        {
          disk->read_hook = read_hook;

          grub_disk_read (disk, blknr, skipfirst,
                          blockend, buf);
          disk->read_hook = 0;
          if (grub_errno)
            return -1;
        }

grub_disk_read will call the hook when it's appropriate.

btw, The blocklist command works for files in ntfs partition.

-- 
Bean


