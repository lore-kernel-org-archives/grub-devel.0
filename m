Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8DBq-0002m1-2h
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 07:48:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8DBo-0002lv-NI
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:48:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8DBm-0002lX-Sq
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:48:00 -0400
Received: from [199.232.76.173] (port=35996 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8DBm-0002lN-KD
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:47:58 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:28891)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8DBm-0005Tx-2M
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:47:58 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1638924tia.10
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 04:47:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=+DHhCU17DVLPZZFlO0rMmrdtqu3zejQN/QC5rQidkl4=;
	b=trDZnA4UNZHwVZ+nHs/blasPzgRojmnr77V5VKyU2ypLxnKV5uH0je7ztVH3KqIY55
	h0wzwWqpNJYYfh44r0xQZ7h0N0TcJNP76MUK01W8nGbnTqDW4LZQDmiD9+gYeYu2lbBg
	qMtGSdHwI2pt+6xIpMQBwpm5iQSDsyglQ+V98=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=lxXUe/8AeCTnRo2jd2dk6zHuf5qRWQrI6YQo+RQyy+BvwwOQtwva/tcqZ71kFjSjNp
	hFczhb2Op9uR6nVsd6P7uA4VR2H0DmeAn6QskfFDD+ao1yoV+86OM398zrYsozsb0GIQ
	AkT3YgkjlkogekEgnA1bqsRGEBHZLaJV6IgHo=
Received: by 10.110.49.6 with SMTP id w6mr4275038tiw.6.1213616875926;
	Mon, 16 Jun 2008 04:47:55 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 16 Jun 2008 04:47:55 -0700 (PDT)
Message-ID: <ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
Date: Mon, 16 Jun 2008 19:47:55 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213615227.6330.3.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Mon, 16 Jun 2008 11:48:00 -0000

On Mon, Jun 16, 2008 at 7:20 PM, Javier Mart=EDn <lordhabbit@gmail.com> wro=
te:
> El lun, 16-06-2008 a las 19:03 +0800, Bean escribi=F3:
>> In that case, I suggest more dramatic
>> action, like replacing lzo with a strong compression algorithm, like
>> lzma, which would save a few thousand bytes.
>>
> Hmm.. that could be done without too much fuss (except the part of
> implementing the decompressor in assembly for each platform...), but
> we'd probably need to test both the change of size in the decompressor
> code and the gains in compression. Since lzma is quite complex, the
> substitution might not pay off...

Hi,

Well, I did some testing a while ago, the result is in:

http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00114.html

Even with lzo compressed image core.img, lzma can save up to 5K.

--=20
Bean


