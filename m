Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhiWc-0006sj-1I
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 08:01:34 -0500
Received: from [140.186.70.92] (port=40545 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhiWZ-0006sN-By
	for grub-devel@gnu.org; Tue, 25 Jan 2011 08:01:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PhiWY-00027n-DY
	for grub-devel@gnu.org; Tue, 25 Jan 2011 08:01:31 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:46247)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PhiWY-00027g-7o
	for grub-devel@gnu.org; Tue, 25 Jan 2011 08:01:30 -0500
Received: by iyj17 with SMTP id 17so6151422iyj.0
	for <grub-devel@gnu.org>; Tue, 25 Jan 2011 05:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=WYpto9FEMR2/xA2h+4McWIkUagc1HpUxNFAjJDhBYrs=;
	b=wq+CaxvLhKGbNy6JT7E+efokYgBZ7krxvGOzvexTT5X2XwDknDr/vDPuhP3W2bKDF/
	AxLn/ciM8X83Aj3YjKUTrrrYljtiuzR0Bd8BXZbwT+c2X0jKCpfW3pQrNqVgD0OWG4M9
	UuRN9jMwLbEEw3gEbPDZQiQaQP6EWepb+rlvY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=LNvgdmbrA6cHsvhcD4DrK+GtmOduG/jE8ONNcdQDYQtBDdEUMWRYeudmg0ADWg/qHE
	9A2Ehuqj7DpFDTyxliW9X+3dRVNHVoHmj8dRmlsIaHn3OPgDUZR323P+Woo0wZ52JIN1
	N3TuYhGVJpol69KZerCr23RRt067pG/nj0dkk=
Received: by 10.42.165.136 with SMTP id k8mr6561150icy.456.1295960489378; Tue,
	25 Jan 2011 05:01:29 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.180.135 with HTTP; Tue, 25 Jan 2011 05:01:09 -0800 (PST)
In-Reply-To: <4D3EB711.2070906@gmail.com>
References: <AANLkTinL5ytCsD-a112pXuXSq6DS3O5zFn9Lof2j+jaW@mail.gmail.com>
	<4D3D9345.7000204@gmail.com>
	<AANLkTi=QLe3LTZD+aWb7ZscscknmwTsCYF93Z1xOKO2D@mail.gmail.com>
	<4D3E766D.9050307@gmail.com>
	<AANLkTin+OJcpaPMz68HTB6r=RNRC0DhSvmUnF8UPj=VD@mail.gmail.com>
	<4D3EB711.2070906@gmail.com>
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Tue, 25 Jan 2011 18:31:09 +0530
Message-ID: <AANLkTin-e53gpG73AQik36Jm4jr9ZEeey_wLTaUZO9hO@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Regarding writing into raw file
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jan 2011 13:01:32 -0000

Actually i'm writing to the first 512 bytes only.
The value of SECTOR_SIZE is 512.

Also i noticed that in loadenv.c, while reading the from grubenv file,
read_hook is called. Why the read_hook is not called in this scenario?

2011/1/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 01/25/2011 11:34 AM, Gnanasekar Loganathan wrote:
>> =C2=A0 =C2=A0 if(grub_disk_write(disk, part_start, 0, SECTOR_SIZE, nvbuf=
) ) {
>>
> Writes as well as reads are to partition, not to entire disk erand so
> are the sector numbers
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

