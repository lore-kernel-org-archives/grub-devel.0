Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OlJSv-0001B3-Ec
	for mharc-grub-devel@gnu.org; Tue, 17 Aug 2010 06:32:21 -0400
Received: from [140.186.70.92] (port=48198 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OlJSr-00019X-FE
	for grub-devel@gnu.org; Tue, 17 Aug 2010 06:32:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OlJSr-0007qZ-7M
	for grub-devel@gnu.org; Tue, 17 Aug 2010 06:32:18 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:65465)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OlJSr-0007qF-57
	for grub-devel@gnu.org; Tue, 17 Aug 2010 06:32:17 -0400
Received: by gxk9 with SMTP id 9so640650gxk.0
	for <grub-devel@gnu.org>; Tue, 17 Aug 2010 03:32:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=5heJOsfnImGF9v1BBz4HwX6h9gqTrWL2182OrUm0SwA=;
	b=hZzEx0tnXAwfOVcvRSqxpZVT6rTuoaQCWNsj3bHxEuvGrp9oEGxgk/kK82CjNhbqSp
	BUqZUUA0gkZDyEfMs1YXYlVdYgzFgBrS8vf/NkptZve1QLTGBkHeRf5CE6sZFtsLZnl0
	8zeU8Ehew1yb5oky9JmFySRbWeilI+7Hk/PPY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=MXxrwoKpIHWT7hxPLUlTfpeasfOSCn3DdwxeKz++use+4p/veTf0PIZaOTmgw1Bzn/
	g2r3iPgkPPdSeCxb2LzlSuj6xmLD31k++5l7fDcUBYLnVAsq2NS9zssi/qAotXcuIY3F
	E6I59vq8SCwGWqtaIa8OrmkECihjDOQM7L1b4=
MIME-Version: 1.0
Received: by 10.231.33.73 with SMTP id g9mr6619026ibd.117.1282041132654; Tue,
	17 Aug 2010 03:32:12 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.158.146 with HTTP; Tue, 17 Aug 2010 03:32:12 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1008152354310.823942@oretfbsg.ybpny>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
	<alpine.GSO.2.00.1008152354310.823942@oretfbsg.ybpny>
Date: Tue, 17 Aug 2010 12:32:12 +0200
X-Google-Sender-Auth: gJj9Zkz3GfkRkOfkTdYtikYhNu0
Message-ID: <AANLkTim6ZjgDCti4Y_tuWa2_TbviBf6x6Drq1qMir-hz@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-setup on ZFS (Re: [PATCH] Enable `grub-probe -t device'
 resolution on ZFS)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 17 Aug 2010 10:32:19 -0000

2010/8/16, Seth Goldberg <seth.goldberg@oracle.com>:
>> Implicit approach only works for mirrored setup.  If you want to install
>> to all
>> members in a non-mirrored pool, you still need explicit approach, so I'd
>> only
>> implement implicit one if there's a clear benefit, such as the protection
>> offered by mirroring.  I would check if zfs.mod from grub-extras provides
>> this
>> protection before trying to answer this question.
>
>    That's true -- right now, we only support root on an n-way mirrored pool.
> If support is expanded in the future, why wouldn't a similar
> grub_util_raid_getmembers() not work in an analagous way to the mirrored
> case?

Sorry, it would work.  I just didn't think of this possibility because I find it
confusing.

In a mirrored setup, grub-setup does what user expects (copiing core.img
to each disk).  In a non-mirrored array, user could think grub-setup will do
the analogous (interleaving core.img), but this wouldn't work, so what
you propose is to do something different which would work but is probably
not what user expects.

Not that this matters a lot (in the end user can boot), but I can't see any
advantage in providing two ways to do the same thing, specially when it
isn't obvious they are equivalent.

Also, in ZFS there isn't a single device name that identifies the whole pool
(as with mdraid), which would make the semantics even more confusing.

-- 
Robert Millan

