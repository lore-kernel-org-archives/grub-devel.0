Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NcRdo-0001Wc-2N
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2010 17:54:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NcRdm-0001Ut-QA
	for grub-devel@gnu.org; Tue, 02 Feb 2010 17:54:38 -0500
Received: from [199.232.76.173] (port=37805 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NcRdl-0001Sv-2u
	for grub-devel@gnu.org; Tue, 02 Feb 2010 17:54:37 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <bruce.dubbs@gmail.com>) id 1NcRdj-0004vZ-V4
	for grub-devel@gnu.org; Tue, 02 Feb 2010 17:54:36 -0500
Received: from mail-yw0-f189.google.com ([209.85.211.189]:47835)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NcRdj-0004vT-NF
	for grub-devel@gnu.org; Tue, 02 Feb 2010 17:54:35 -0500
Received: by ywh27 with SMTP id 27so613575ywh.1
	for <grub-devel@gnu.org>; Tue, 02 Feb 2010 14:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=qfPmniDOUdD1/rC65BkpXAt5xEE9wC4avXtC6XOo25E=;
	b=GQF86SCfQpUV7qtbAvUNzH3ggNUxkDafkpJoD7/8IDTirZkLTHnAOBB3OpMcJYeMCj
	dsoGrBvzX09IKfqddEnMQdZDyJtc+lr1U4VfriKYXxP/j5GgOxzHoEoSQCgvK3KmLGNl
	4ytd7vxXuYbalhGAF9LyqwDpW1knQDQZrrByU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Wms7c3t6JZNzct4NmOH/rnAl81EecZ71rT2Y4a27beUenFOa3TEiIxBqtSew4ZJ7dL
	A1FAwc7Z6UZTF3Li+VypIaTNpPCE34t2Zq7MryA7jhzCrl2iGrnDYoTNRdv7aDidqwHU
	fNJ61LjLuRRNiWpyyUe4w1Zi8ZPUZSsexEaVY=
Received: by 10.90.7.13 with SMTP id 13mr5986362agg.75.1265151273540;
	Tue, 02 Feb 2010 14:54:33 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 13sm4320018gxk.5.2010.02.02.14.54.32
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 02 Feb 2010 14:54:32 -0800 (PST)
Message-ID: <4B68AD27.8040200@gmail.com>
Date: Tue, 02 Feb 2010 16:54:31 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100201213214.GA25719@pina.cat>	<20100202004351.GE14665@turki.gavron.org>
	<20100202223640.GC1764@pina.cat>
In-Reply-To: <20100202223640.GC1764@pina.cat>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Simplified Chinese screenshots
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
X-List-Received-Date: Tue, 02 Feb 2010 22:54:39 -0000

Carles Pina i Estany wrote:
> Hi,
> 
> On Feb/01/2010, Chris Jones wrote:
>> On Mon, Feb 01, 2010 at 04:32:14PM EST, Carles Pina i Estany wrote:
>>> Hi,
>>>
>>> Aron Xu sent me some screenshots of Grub booting time in Chinese:
>>>
>>> http://carles.lastdot.org/Screenshot-QEMU.png
>>> http://carles.lastdot.org/Screenshot-QEMU-1.png
>>> http://carles.lastdot.org/Screenshot-QEMU-2.png
>> Thanks for posting this -- quite impressive. It would be nice to
>> upload a few such multi-lingual screenshots to a grub-gallery section
>> of the wiki, don't you think..?
> 
> When more translations will be done I will consider/do it. If someone
> wants to do please go ahead :-)
> 
>> Nice to see that there are users who are able to do some useful stuff
>> with the new grub, especially since lately, I have seen a couple of
>> trolls spreading some pretty inane FUD about the new grub on the
>> debian-user mailing list.
> 
> I haven't read the insane FUD(s). One important thing that we are on it
> (Bruce I think) is writing documentation. Ok, we usually don't like it,
> but the time spent writting http://grub.enbug.org/TestGettext payedback
> very fast with the screenshots and I hope that more translators testing
> the translations... and people understanding a bit how it works or how
> to test it.

Yes, I'm working on documentation, but am concentrating on user level 
docs.  Programing documentation is another matter.

Progress is slow due to outside commitments, but I'm close to updating 
all the web (not wiki) pages.

   -- Bruce



