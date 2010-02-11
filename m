Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfVTQ-0005ej-09
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2010 04:36:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfVTN-0005dZ-ML
	for grub-devel@gnu.org; Thu, 11 Feb 2010 04:36:33 -0500
Received: from [199.232.76.173] (port=33545 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfVTM-0005cj-7d
	for grub-devel@gnu.org; Thu, 11 Feb 2010 04:36:32 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <hramrach@gmail.com>) id 1NfVTI-00007d-K8
	for grub-devel@gnu.org; Thu, 11 Feb 2010 04:36:31 -0500
Received: from fg-out-1718.google.com ([72.14.220.158]:45062)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NfVTI-00007N-7P
	for grub-devel@gnu.org; Thu, 11 Feb 2010 04:36:28 -0500
Received: by fg-out-1718.google.com with SMTP id e21so193787fga.12
	for <grub-devel@gnu.org>; Thu, 11 Feb 2010 01:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=XykoexV04OEkCLj+iFJeJF0UGNLeoPHrtfQCLc9/AKY=;
	b=JYPepuTILIlIdQdsBUKewb8k4udQbi2VtKmDEjlItQipqNTZP/gDkVtHDkl/gxrU9t
	DI9uId7/v7hslpvCQJPC8n8lJFSu44o9poQs1X/I8/A8HKu2tf922k+j0yEt5oj5/wSC
	PbJjLl64tMHeSktnKF7Fgo3JhI3aDRP+esSHE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=CkJG9KMp7Auv60zZM2NDPN5tKKb7gJY9BLDT5kU/M1On61YIaHTfCTPOBnEi2ni31O
	jHKpFBKfk/gVZUXOp3YlJ9KC70Y93fl6sUUildtKDk8WIlNHJcH7Y0iHRcxtXjEKrHPI
	ATZ9PKXfzKEo58//W+chkJDRmxmJotiIoKYrY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.193.139 with SMTP id j11mr177855hbi.127.1265880984232; 
	Thu, 11 Feb 2010 01:36:24 -0800 (PST)
From: Michal Suchanek <hramrach@centrum.cz>
Date: Thu, 11 Feb 2010 10:36:04 +0100
X-Google-Sender-Auth: f851febe6873038f
Message-ID: <a5d587fb1002110136l420b5745l655ab8bac8d5026e@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Grub2 usability [Was: Simplified Chinese screenshots]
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
X-List-Received-Date: Thu, 11 Feb 2010 09:36:33 -0000

On 3 February 2010 04:42, Chris Jones <cjns1989@gmail.com> wrote:
> On Tue, Feb 02, 2010 at 05:36:40PM EST, Carles Pina i Estany wrote:
>>
>> Hi,
>>
>> On Feb/01/2010, Chris Jones wrote:
>> > On Mon, Feb 01, 2010 at 04:32:14PM EST, Carles Pina i Estany wrote:
>> > >
>> > > Hi,
>> > >
>> > > Aron Xu sent me some screenshots of Grub booting time in Chinese:
>> > >
>> > > http://carles.lastdot.org/Screenshot-QEMU.png
>> > > http://carles.lastdot.org/Screenshot-QEMU-1.png
>> > > http://carles.lastdot.org/Screenshot-QEMU-2.png
>> >
>> > Thanks for posting this -- quite impressive. It would be nice to
>> > upload a few such multi-lingual screenshots to a grub-gallery section
>> > of the wiki, don't you think..?
>>
>> When more translations will be done I will consider/do it. If someone
>> wants to do please go ahead :-)
>
> I wish I could.. elegant scripts like Bengali, Tamil, would be such a
> nice addition to the usual 7-bit ascii sreenshots.
>
>> > Nice to see that there are users who are able to do some useful stuff
>> > with the new grub, especially since lately, I have seen a couple of
>> > trolls spreading some pretty inane FUD about the new grub on the
>> > debian-user mailing list.
>>
>> I haven't read the insane FUD(s). One important thing that we are on it
>> (Bruce I think) is writing documentation. Ok, we usually don't like it,
>> but the time spent writting http://grub.enbug.org/TestGettext payedback
>> very fast with the screenshots and I hope that more translators testing
>> the translations... and people understanding a bit how it works or how
>> to test it.
>
> Inane, not insane.. But I thought I'd mention the fact that on usually
> fairly rational mailing lists such as debian's, there appears to be a
> trend right now.. some inexperienced user hoses his box, complains, and
> a few would-be gurus start spreading rumors..
>

I haven't read those FUDs but it's completely true that it's much more
likely to get your box hosed if you install grub2 than any other boot
loader I tried so far.

There has been no issue with grub legacy for ages (probably due to
lack of any development whatsoever) but there were at least two
different bugs in Debian grub2 packages which would render a box
unbootable by just upgrading grub2.

The fact is that grub2 is usable for may things but is still under
development and so far is not stable, at least not at the level of
stability users expect from stable or even testing Debian packages.

I would gladly recommend grub2 rescue disk as a backup solution or
feature preview but grub2 as the primary bootloader is a pain in the
backside.

Thanks

Michal


