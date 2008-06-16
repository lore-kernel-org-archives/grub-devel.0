Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8Dy0-00034h-Kr
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 08:37:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8Dxy-000338-HW
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:37:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8Dxx-00032S-PX
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:37:45 -0400
Received: from [199.232.76.173] (port=54546 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8Dxx-00032A-GH
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:37:45 -0400
Received: from ag-out-0708.google.com ([72.14.246.245]:47035)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8Dxx-0006CJ-6I
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:37:45 -0400
Received: by ag-out-0708.google.com with SMTP id 31so8721152agc.10
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 05:37:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=JUOSC90iNgtY+wp84MYocB5KCp5ByCZ9/918/TgjWFw=;
	b=gdBtmittY7ysZrm45AYAQUU7z1XUikX7/KJnCf/EHonxIfU/2A8/FQXk/urvP1hZnC
	z4vyGYhfYYK6B3urg/zyXq86Srs1QkWtCMVpHasAWKtD4/ncDDfkRiLIbehlLhOWew9m
	lqJ0/IAqx942L6nToMAbKsPBinBz0vmAQPBvg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=os6jQFlTs7uOcrznS32mhsiKdzLtWGI6QRSYTeUQzed90yhOiD5OhdW3R1nM2yAibW
	995Uw/7e1fFUdqaGz0l0qQzwOcVkb1KfR4zeyYTnwvbdgUsq/fpxtKQEoeUOwa99nCPq
	eddQAskxLMACh2f5ZfhWRAGt5SQkpaogsMTsc=
Received: by 10.110.63.6 with SMTP id l6mr4308171tia.4.1213619863463;
	Mon, 16 Jun 2008 05:37:43 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 16 Jun 2008 05:37:43 -0700 (PDT)
Message-ID: <ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
Date: Mon, 16 Jun 2008 20:37:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213618146.6330.6.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost>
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
X-List-Received-Date: Mon, 16 Jun 2008 12:37:47 -0000

On Mon, Jun 16, 2008 at 8:09 PM, Javier Mart=EDn <lordhabbit@gmail.com> wro=
te:
> El lun, 16-06-2008 a las 19:47 +0800, Bean escribi=F3:
>> Well, I did some testing a while ago, the result is in:
>>
>> http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00114.html
>>
>> Even with lzo compressed image core.img, lzma can save up to 5K.
>>
> You mean that even with an already compressed LZO image, LZMA can
> further compress it another 5 KB? Then I guess we're in! The only
> problem of LZMA that could become a blocker is it's expansive memory
> use, but the core image is small enough not to need more that a few KBs
> of memory for decompression, I hope.

Hi,

But do we really need those space ? I think lzo is working fine, we
should avoid switching unless there is a good reason to do so.

--=20
Bean


