Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPTkm-0000CO-1z
	for mharc-grub-devel@gnu.org; Sat, 11 Jul 2009 00:00:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPTkk-0000BX-CJ
	for grub-devel@gnu.org; Fri, 10 Jul 2009 23:59:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPTkf-0000AD-RG
	for grub-devel@gnu.org; Fri, 10 Jul 2009 23:59:57 -0400
Received: from [199.232.76.173] (port=53663 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPTkf-0000AA-Li
	for grub-devel@gnu.org; Fri, 10 Jul 2009 23:59:53 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:49154)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MPTkf-0005WV-7i
	for grub-devel@gnu.org; Fri, 10 Jul 2009 23:59:53 -0400
Received: by pxi31 with SMTP id 31so893507pxi.14
	for <grub-devel@gnu.org>; Fri, 10 Jul 2009 20:59:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ujHplFLmmCKV/navTiVr2TaDFuZQEMQfy0jAwtCaAmw=;
	b=JPgA7qP9UsOPp5A0PbFoeeiyXPIh+iu+RHdDCk5QY2GHqLkAEd3aBd1ivkdEjJJSvb
	2WHw1wkJ1YvuDD+wrDXgvbN0e93MXORStAVaUo5+7iIPUmD0gMKWCY3tHKQuOysBrkEO
	7DLHYQJHDhe9a83LAgWP785I25IZEiI6g67bU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=E/84249iZYy5POeGMpsJB/U27WQ/NY53UxJqA6WstctAHRy24iPfJXs7rn6ZMm+MMm
	PoVVKkuEy1mdWbmeWm+z2vxf1vQA+QR8cV84kX64dEKKSUjPJoHZh//B3PUIYN8gP7Ya
	67Sv2uuSPSYCYAeDtCsQg1PfLx+DUUu8xLy88=
MIME-Version: 1.0
Received: by 10.115.54.7 with SMTP id g7mr4291468wak.147.1247284792291; Fri, 
	10 Jul 2009 20:59:52 -0700 (PDT)
In-Reply-To: <20090710202006.GA23349@thorin>
References: <20090709160301.GA29422@thorin>
	<ca0f59980907100728y31203d4g262499d99230a138@mail.gmail.com>
	<20090710174115.GI17114@thorin>
	<20090710.111828.59251298.davem@davemloft.net>
	<20090710202006.GA23349@thorin>
Date: Sat, 11 Jul 2009 11:59:52 +0800
Message-ID: <ca0f59980907102059q41b546abh2643f9d129d56272@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: OLPC regression, ofdisk stops working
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
X-List-Received-Date: Sat, 11 Jul 2009 03:59:58 -0000

On Sat, Jul 11, 2009 at 4:20 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jul 10, 2009 at 11:18:28AM -0700, David Miller wrote:
>> From: Robert Millan <rmh@aybabtu.com>
>> Date: Fri, 10 Jul 2009 19:41:15 +0200
>>
>> > On Fri, Jul 10, 2009 at 10:28:03PM +0800, Bean wrote:
>> >> Hi,
>> >>
>> >> There is something wrong with r2132, now childtype is a pointer, so
>> >> sizeof childtype =3D=3D 4, the name would be truncated to 4 character=
s.
>> >
>> > Bean, you never cease to amaze me. =A0I admit the "interesting, exactl=
y
>> > the word size" idea crossed my head, but I didn't reach any conclussio=
n
>> > out of it :-)
>> >
>> > Nice catch. =A0Will you commit this, or want me to?
>>
>> Good catch, I thought I had gotten all of those size
>> conversions correct, guess not :-/
>
> Don't worry about it, shit happens.
>
> Btw, I just committed it. =A0I found another instance of the same problem=
 in
> that file, which I fixed as well.

Hi,

Oh nice. BTW, I just notice a small error in my previous patch, the
size of childname is IEEE1275_MAX_PROP_LEN instead of
IEEE1275_MAX_PATH_LEN, I've committed the fix now.

--=20
Bean


