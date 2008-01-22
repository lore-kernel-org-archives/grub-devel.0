Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHJkJ-0002Qt-DD
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 09:04:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHJkI-0002PS-5Q
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:04:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHJkF-0002LO-DJ
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:04:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHJkF-0002LE-3L
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:04:55 -0500
Received: from rv-out-0910.google.com ([209.85.198.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHJkE-0000Z9-DL
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:04:54 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3538280rvf.6
	for <grub-devel@gnu.org>; Tue, 22 Jan 2008 06:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=M0KCMqS2BryURqohpofcCscq5CZIK2OqBj061rNlkiM=;
	b=Yz7bkeIlUKpcUTFpmKMCvOr3rCG4kjB3Z+58cTbDPf1HHZY0iDn7OUr1667qE37qru6xpfHQ4yqH9kojI8/Fgj540/2yDZdbLzXwYZux196ms8oEMzh72VJgTbpi9dBdC69AA/9k5sqYqtS9Mc3wgG2ziUA03ynMK8zW8+QNB2o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=pyihIO4sgNXMTI+yyLpBmmVZAW9qfWSO+hBHyma9BZJPy2UnLeMAKVRa9/MZbvOIAeHWEDhFP8DoDu9ROufU2b52p2eM2lD22WL9OOWO1qStYvMQOvD2GcmhfES4e3A6mLorBgeQ01yQrJ4KW4GH9ZRJhsxY0nwQM9cc1RHSBgc=
Received: by 10.140.187.10 with SMTP id k10mr1880456rvf.95.1201010682271;
	Tue, 22 Jan 2008 06:04:42 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Tue, 22 Jan 2008 06:04:42 -0800 (PST)
Message-ID: <ca0f59980801220604s12e1cebfgbdf3bda1207d3413@mail.gmail.com>
Date: Tue, 22 Jan 2008 22:04:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87hch7xyvt.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801090921x7403159fjd40f89f4e272574d@mail.gmail.com>
	<ca0f59980801140836m429c1db6r9026b49dfb936a51@mail.gmail.com>
	<87abn74ajo.fsf@xs4all.nl>
	<ca0f59980801150554hf8c173egef24ee00134340b0@mail.gmail.com>
	<87k5mbyxj4.fsf@xs4all.nl>
	<ca0f59980801150636t114baa79h76c6253d3cea8ff5@mail.gmail.com>
	<87bq7nyt5b.fsf@xs4all.nl>
	<ca0f59980801150815jac5a02fm821bce0e95bfebdc@mail.gmail.com>
	<ca0f59980801151248t6c4c5debjc3a61318b74f98c2@mail.gmail.com>
	<87hch7xyvt.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] jpeg image reader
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
X-List-Received-Date: Tue, 22 Jan 2008 14:04:58 -0000

On Jan 21, 2008 6:21 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> Hi,
>
> > i finish converting the idct and color code, now it should be ok.
>
> If you are 100% sure all code is yours and there are no legal issues,
> feel free to commit it.  Your code looks good to me :-)

Committed. when you have time, please review my png patch as well.

-- 
Bean


