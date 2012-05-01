Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPJOO-0008PI-H1
	for mharc-grub-devel@gnu.org; Tue, 01 May 2012 16:09:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50398)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPJOL-0008Ok-NP
	for grub-devel@gnu.org; Tue, 01 May 2012 16:09:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPJOK-0002nG-4I
	for grub-devel@gnu.org; Tue, 01 May 2012 16:09:45 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:49342)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPJOJ-0002m5-Tt
	for grub-devel@gnu.org; Tue, 01 May 2012 16:09:44 -0400
Received: by qcsd16 with SMTP id d16so2511333qcs.0
	for <grub-devel@gnu.org>; Tue, 01 May 2012 13:09:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=QJIYc0WNNm3l76vWZ5zLC7DbTTHUOSBwt0Vyn6DvctQ=;
	b=iI0Hi9xw67moPRK/pzNjXOHzXF3e/dgnvaLIzaENOT8CRVAVPsl8N21U+6LIwoD27L
	+qKWNmw+idnzwrY5du6edVsVK/RZhE7R0Vm8FjTQj20Exxr6oYac2PeAbHcIuKWXb2DS
	43rckLTfoorA+VPL3GOuzUDWwCnomORRv24vZDJys++6ie5+vt5Vmat2hBsxNDzFLFPf
	GTJJpCJ6/FWCeFcovfs1Qbp1w/cBRiAS9QnWxdB5Y5pdfubH6N9AvGJe9cIyw9STJJW0
	pvlQccAW1LquSD02aFIVe8+Jf3lXK3EJH7w/dzHmvhAAJizahi3dmHwOIxHQ5sITi4av
	pTSQ==
MIME-Version: 1.0
Received: by 10.224.178.135 with SMTP id bm7mr9691628qab.51.1335902982347;
	Tue, 01 May 2012 13:09:42 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Tue, 1 May 2012 13:09:42 -0700 (PDT)
In-Reply-To: <4FA04234.2060002@gmail.com>
References: <CAF-6-Q3wDjwHRCmuAgc8BWkJaASjOH7RULbyxU7N0qywigSA7Q@mail.gmail.com>
	<4FA034B2.2030400@gmail.com>
	<CAF-6-Q2nj3Jh7e=0dovm6RDSa8FY9jJgT3mEB33Y3Y-MVDd9Tw@mail.gmail.com>
	<CAF-6-Q3UShPLwV1d_iKg1K-GcSxdj5CzABAz=hc76seHOWNJzA@mail.gmail.com>
	<4FA03FF2.30607@gmail.com>
	<CAF-6-Q1E1LfngAmajoVBdth-GinQqYBgOSuM6mCh9m5-49dXQw@mail.gmail.com>
	<4FA04234.2060002@gmail.com>
Date: Wed, 2 May 2012 04:09:42 +0800
Message-ID: <CAF-6-Q3Fojnk7FTm9BF+YzKSs3eNZ=iXjRqh1tmhT-61WrJm-g@mail.gmail.com>
Subject: Re: Mysterious memory corruption bug
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Tue, 01 May 2012 20:09:47 -0000

On Wed, May 2, 2012 at 4:06 AM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 01.05.2012 22:02, Bean wrote:
>> Hi,
>>
>> Yeah, I have a patch that save the buffer for later use when there is
>> no data, it can solve the unnecessary alloc/free loop.
> No, what I mean: allocate a buffer once for every card and then do
> send/recv with only this buffer and copy to/from it when necessary. This
> way if the card DMAs the packet to the same buffer it won't corrupt
> anything.

Hi,

It's not ok with fragmentation, since there could be multiple ethernet
packet for an ip packet, we need to store the buffer for assembling.

--=20
Best wishes
Bean

