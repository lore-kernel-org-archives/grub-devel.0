Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLx8r-0001P0-AF
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 06:34:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLx8n-0001I9-Ho
	for grub-devel@gnu.org; Wed, 01 Jul 2009 06:34:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLx8h-00018x-2R
	for grub-devel@gnu.org; Wed, 01 Jul 2009 06:34:12 -0400
Received: from [199.232.76.173] (port=47972 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLx8g-00017a-Sy
	for grub-devel@gnu.org; Wed, 01 Jul 2009 06:34:06 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:53710)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MLx8f-0003G7-18
	for grub-devel@gnu.org; Wed, 01 Jul 2009 06:34:05 -0400
Received: by ewy4 with SMTP id 4so993799ewy.42
	for <grub-devel@gnu.org>; Wed, 01 Jul 2009 03:34:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gNON5xGTUj9UETR7xvTV2PL0dkX+Wla80DAwvu5b/4I=;
	b=gdSY3+wvw8vwJ6ztwiI/vHV85/vN3iczij/hXBV20eodFAtVIwBxpDlrZeQRzSs44H
	67c1CnyGwPvmFOVG1FWofrq+NGHh2nmjBUAI2eE8EW494BOHApu3GGeltMAwRZ4m8T57
	T+Sj/G26+GAMAFphQd5pcjFWvVS9e2BYsyoaM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=d/dGJ/cy1/LkvhChfoG64oWGUfJdZbOhLT2B3zMXu5LgESN0gbM5zcLNo+XmA6+V1J
	A6d3l6cFfnxsaoPy+mzowrIWCuUdNLyenpivyDhjPOA6N5zfrL69Th1ZmL4lRVPmnIYZ
	MqZWc/VxzifSvoVmfUBJFIH4I33ccLqI2tNl8=
MIME-Version: 1.0
Received: by 10.210.78.7 with SMTP id a7mr3655448ebb.47.1246444443442; Wed, 01 
	Jul 2009 03:34:03 -0700 (PDT)
In-Reply-To: <1246409687.31826.29.camel@mj>
References: <26199-98075@sneakemail.com> <1246409687.31826.29.camel@mj>
Date: Wed, 1 Jul 2009 12:34:03 +0200
Message-ID: <d7ead6de0907010334i576e9539p383c0d12f07c80d9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Patch for make install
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
X-List-Received-Date: Wed, 01 Jul 2009 10:34:14 -0000

Hello

On Wed, Jul 1, 2009 at 2:54 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Tue, 2009-06-30 at 22:20 +0200, Yves BLUSSEAU wrote:
>> Hi,
>>
>> this patch correct installation of headers files on Mac OSX.
>>
>> Bug:
>> =A0 =A0 =A0 =A0cp: ./include/grub/cpu is a directory (not copied).
>>
>> I have done a make install under OSX and linux after applying the
>> patch. Now it works on the 2 systems.
>
> Please provide the ChangeLog entry. =A0It's important that you explain th=
e
> patch.
>
> I'd like to have a look how it would affect FreeBSD. =A0I remember that
> there were more problems with header installation on FreeBSD 7.2, but I
> didn't have a chance to take a close look.
>
Yesterday on IRC when I spoke with Yves I said exactly the same. I
have FreeBSD 8.0-current and will test this patch and whole grub for
regressions today
> --
> Regards,
> Pavel Roskin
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


