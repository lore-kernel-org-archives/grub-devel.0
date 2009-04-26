Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ly1iX-0001LE-U8
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2009 06:36:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ly1iU-0001KJ-5m
	for grub-devel@gnu.org; Sun, 26 Apr 2009 06:36:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ly1iO-0001JN-As
	for grub-devel@gnu.org; Sun, 26 Apr 2009 06:36:08 -0400
Received: from [199.232.76.173] (port=43959 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ly1iO-0001JG-4i
	for grub-devel@gnu.org; Sun, 26 Apr 2009 06:36:04 -0400
Received: from mx20.gnu.org ([199.232.41.8]:5065)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <forumanarchy@gmail.com>)
	id 1Ly1iN-0008M3-Kl
	for grub-devel@gnu.org; Sun, 26 Apr 2009 06:36:03 -0400
Received: from wf-out-1314.google.com ([209.85.200.172])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Ly1iM-0003vI-G7
	for grub-devel@gnu.org; Sun, 26 Apr 2009 06:36:02 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1390265wfg.24
	for <grub-devel@gnu.org>; Sun, 26 Apr 2009 03:36:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=iNiXDZPja9jhgHoCEcl3md/3JN8SJh0GQmEbYoMe/Ys=;
	b=YZZtZjeSz3wLHl/Rwy8W6G1eKMLGwVjlbjwOhVPFl+DS2iVbHXSrGUM5CrNP3OglwY
	I1jJWVbTq9QEMWe98lKQ3sl5zXCxii7Om6KW6RVlXeP4+ZpXgH/u/c/jMSGs2DdvVj9t
	9glrT/eYdgNGOuG3RGoVAqQqoCk4WEfDGayiQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=LqlGZgnpakcyuAqTWklQypmKoznncAWU6GyqBkZkkOPi5X/LUAFAT7s7ajr0tI5AOq
	6TKTJ5nAIhb1PoA9kQPqNXqDRDMNtxA2KKWK5XAW1M7YnOY2Zs7Q8Oi/71y94DqZS3Hd
	ODGvihopb7NxwzuT0D220YXgVO2H4yTTwuBy4=
MIME-Version: 1.0
Received: by 10.142.44.11 with SMTP id r11mr1056983wfr.18.1240742160392; Sun, 
	26 Apr 2009 03:36:00 -0700 (PDT)
In-Reply-To: <d7ead6de0904260240q4b03b5awaa48942f2fe7f8b1@mail.gmail.com>
References: <d7ead6de0904250914nbe4d29fx35f6a65e0fd4f0b2@mail.gmail.com>
	<7abf96460904251650m5c395dcy8a2b086a5827ef9e@mail.gmail.com>
	<20090426005847.GA18482@nubol.oskuro.net>
	<20090425.181750.36636902.davem@davemloft.net>
	<d7ead6de0904260240q4b03b5awaa48942f2fe7f8b1@mail.gmail.com>
Date: Sun, 26 Apr 2009 20:36:00 +1000
Message-ID: <7abf96460904260336l46341e0fwdd06d0d122188d61@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: zfs preview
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
X-List-Received-Date: Sun, 26 Apr 2009 10:36:11 -0000

Ah, okay. Becoming a little clearer now.

Well anyways, really interested in seeing this ZFS package
implemented, so let's get back-on-topic!!!

Panarchy

On Sun, Apr 26, 2009 at 7:40 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Sun, Apr 26, 2009 at 3:17 AM, David Miller <davem@davemloft.net> wrote:
>>
>> From: Jordi Mallach <jordi@gnu.org>
>> Date: Sun, 26 Apr 2009 02:58:47 +0200
>>
>> > He surely will, yes... if you take into account that phcoder /is/
>> > Vladimir.
>>
>> This reminds me that I've had some serious trouble
>> finding posting in the archives because his postings
>> show up under more than one name :-/
>
> I recently switched to another mailer and so the sender name changed from
> 'phcoder' to "Vladimir Serbinenko". Now I changed it to "Vladimir 'phcoder'
> Serbinenko" in hope to avoid further confusion. Thanks for pointing out.
>>
>> Unfortunately, email is certainly not his forte'
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


