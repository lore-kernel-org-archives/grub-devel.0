Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh4L1-00019X-Gu
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 12:30:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh4Ky-000172-RJ
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:30:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh4Kt-00015K-GL
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:30:03 -0400
Received: from [199.232.76.173] (port=39185 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh4Kt-00015E-7w
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:29:59 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:50174)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh4Ks-0004d3-91
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:29:59 -0400
Received: by bwz22 with SMTP id 22so2013030bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 09:29:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1TxvGSWK5m1rDMo0FrpI6OHkiOw3hwdcdv2WHf4XjSQ=;
	b=ubvqZqwOs9611Ja4aqbDYzMRZQgigoZPmOxE9NvhhDwVeOR4nWJaxe9tqYCPLxxxXb
	ZAjUdHlhbeu800suGNpnTVct1OddwQjXpKmq6oF20iLu4rwQETpd66hjzN1DHLbeQ44Q
	esX68eUj4WAhz1wC4d1K9W44c8+0wvz6XYg7A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=B3BQOevN2XeFTtAS/3ZwHgPN0KxbSSo+IZKLDtwbDTdAVXmjL25pyXqdy0+rVO8E1k
	/G4idqVodEXpSzNoHdZSyVXOJzy4CdHLB4J6bFs9VRXeEBzrleEdPCRINqHX4+d5sxjr
	1QT3GmEHTqKCnzOyxK0KbdFTfoCk+Vu30tWCA=
MIME-Version: 1.0
Received: by 10.204.160.70 with SMTP id m6mr1058461bkx.212.1251476996440; Fri, 
	28 Aug 2009 09:29:56 -0700 (PDT)
In-Reply-To: <20090817133458.GG32551@thorin>
References: <d7ead6de0908141048q5a0c2e87xd559cde27eb1f3c4@mail.gmail.com>
	<20090817133458.GG32551@thorin>
Date: Fri, 28 Aug 2009 18:29:56 +0200
Message-ID: <d7ead6de0908280929p1ac9da13gdbecc215e759df82@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFT, PATCH] Fix file->offset handling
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
X-List-Received-Date: Fri, 28 Aug 2009 16:30:05 -0000

On Mon, Aug 17, 2009 at 3:34 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Aug 14, 2009 at 07:48:40PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> diff --git a/kern/file.c b/kern/file.c
>> index 9b56b88..85092b8 100644
>> --- a/kern/file.c
>> +++ b/kern/file.c
>> @@ -112,6 +112,12 @@ grub_file_read (grub_file_t file, void *buf, grub_s=
ize_t len)
>> =A0{
>> =A0 =A0grub_ssize_t res;
>>
>> + =A0if (file->offset > file->size)
>> + =A0 =A0{
>> + =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_RANGE, "Bad offset");
>> + =A0 =A0 =A0return -1;
>> + =A0 =A0}
>
> This could be a bit more descriptive (e.g. "Offset exceeds file size"), m=
aybe
> even indicate the sizes and/or filename.
>
Fixed and comitted
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


