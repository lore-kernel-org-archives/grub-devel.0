Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGM12-00016L-Ev
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 19:27:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGM10-00015O-Pa
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:27:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGM0w-00013I-7k
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:27:18 -0500
Received: from [199.232.76.173] (port=37619 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGM0v-00013C-VY
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:27:14 -0500
Received: from mail-fx0-f212.google.com ([209.85.220.212]:63228)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NGM0v-0005EG-Ci
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:27:13 -0500
Received: by fxm4 with SMTP id 4so2153589fxm.32
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 16:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6J7NgqqI5IIkAQ36KrjlVDLPQWcEF4j9tGZycv/lFEw=;
	b=Ua7mgyV0qH2eurAF4hmONpg+k/HuAe+TA+LT0MpJNw3sGbTmw/SQG4Fbf7QihYHsM5
	4AzsUbWkpKQ/s9qKOxlWK2SrOHfKh2JFA6lOwu5WCD0ECMHSN2ztj7FYMc4owof996q2
	3uMr5uHWXogs9fhTQrkDn98MbXkhi2fjYxyQM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Y1g0hm7i5gGHraWyOuUpO679JcXUaDfpRaoEElvCQ4cwTg8iThPFG3yVLoIVDbUT3u
	7Fw74nfjiPjF/CHBwNypT2OBx/iNEmZqJcFxTTSeEV8iQRVD0M7JGL0DTPJIFHtJ7QVn
	KBpfwVxMmu/Sk26RyGpsN5+jS+6SNRXN0G8vc=
MIME-Version: 1.0
Received: by 10.239.156.193 with SMTP id n1mr224020hbc.187.1259886427784; Thu, 
	03 Dec 2009 16:27:07 -0800 (PST)
In-Reply-To: <4B17D641.4070000@gmail.com>
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com>
Date: Thu, 3 Dec 2009 18:27:07 -0600
Message-ID: <2e59e6970912031627h5c9839b7wcf01171ee7574c8c@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB device not seen by grub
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
X-List-Received-Date: Fri, 04 Dec 2009 00:27:19 -0000

2009/12/3 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Chris Jones wrote:
>> I am trying to have grub boot off a partition on a USB stick.
>>
>>
> You can't chainload to disk invisible by BIOS. But you can load
> supported OSes from it.

What would be necessary to enable chainload to such devices?  Install
an IRQ 19 handler?  Invoke the extension ROM of the host adapter so
that it hooks IRQ 19?  Hook some other system calls?


