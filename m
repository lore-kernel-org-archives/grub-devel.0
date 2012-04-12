Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SILFz-0008PZ-FL
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2012 10:44:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33470)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SILFs-0008PM-53
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:44:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SILFk-0002hg-3i
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:44:11 -0400
Received: from mail-vb0-f41.google.com ([209.85.212.41]:46752)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SILFj-0002e2-TH
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:44:04 -0400
Received: by vbbey12 with SMTP id ey12so1754924vbb.0
	for <grub-devel@gnu.org>; Thu, 12 Apr 2012 07:44:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=PZRbFrcovjFw16fjjNy4dCkRkszzwe0sErb3eV9gNsM=;
	b=Oa45t3p++7v1NaH8wQwhRfOLUv6+8mk4yQ4kFV0f/n6GWWth461qQJSnK7PReJY48M
	8EnHZX2Odo2WICLDPvrfRYCvMonK/uWgQTYqYhoVg58/5YC7WFC5fwEQoAJYw/jfbOB/
	FU3mjA62RRloT7xNWGWLAqw2xwYVPX30FWeHT3V8zp3vMd/cqD597KZYhj1deFs6cHwK
	WcciDKc67As/leacGGe5/cb538uqELBKCEGCMNNmtUGSbj+LaNkBS9qS2cGk+na2F19o
	AImW0YlP12teUgx88rGN3f9u8E2FbLBEHNVH8UavfEWGnOZC1HwNZioS1/aTTPdhOYwQ
	lqWQ==
Received: by 10.52.98.8 with SMTP id ee8mr1135204vdb.49.1334241842171; Thu, 12
	Apr 2012 07:44:02 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.176.137 with HTTP; Thu, 12 Apr 2012 07:43:46 -0700 (PDT)
In-Reply-To: <4F86DFB9.4010702@gmail.com>
References: <CAF49s6Ge9LZ50rVxeoSDssXAPAS3SoekUkgLuKU30sL2LyCPsQ@mail.gmail.com>
	<4F86DFB9.4010702@gmail.com>
From: tripun goel <tripun@gmail.com>
Date: Thu, 12 Apr 2012 20:13:46 +0530
Message-ID: <CAF49s6FddAUgNrGx0_r4n1D77Un9n6Rtkx7j-vE9bTS2OC7vDQ@mail.gmail.com>
Subject: Re: disklabel support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Apr 2012 14:44:18 -0000

On Thu, Apr 12, 2012 at 7:29 PM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 12.04.2012 14:52, tripun goel wrote:
>> Hi all ,
>> Well I =A0wonder whether there is a way for =A0grub2 to support 64 bit
>> disklabels (for eg =A0DragonflyBSD disklabel) or not ? I could not find
>> it =A0on any help manual
> Do you have the documentation on on-disk format.
 Please see if this helps ?
http://leaf.dragonflybsd.org/cgi/web-man?command=3Ddisklabel64&section=3D8

>> If not , then can somebody suggest how should i go about editing the
>> source code to add support for such a disklabel .
> If the difference from standard disklabel is minor (e.g. only type
> change) the best way is to have a grub-core/partmap/bsdlong.c which
> defines MODE_LONG and modify grub-core/partmap/bsd.c to change types,
> module name and partmap name (must be in [a-z]+, hence no name "bsd64"
> is possible) when MODE_LONG is defined
>> Please help
>> Thank you
>> Tripun
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

