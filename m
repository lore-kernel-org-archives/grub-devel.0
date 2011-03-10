Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Py6Tx-0006wN-S8
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2011 12:50:33 -0500
Received: from [140.186.70.92] (port=48477 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pxktm-0000AY-MO
	for grub-devel@gnu.org; Thu, 10 Mar 2011 13:47:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nomadium@gmail.com>) id 1Pxktj-0008TF-VR
	for grub-devel@gnu.org; Thu, 10 Mar 2011 13:47:46 -0500
Received: from mail-yx0-f169.google.com ([209.85.213.169]:61619)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nomadium@gmail.com>) id 1Pxktj-0008Sz-TB
	for grub-devel@gnu.org; Thu, 10 Mar 2011 13:47:43 -0500
Received: by yxt33 with SMTP id 33so1060097yxt.0
	for <grub-devel@gnu.org>; Thu, 10 Mar 2011 10:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type;
	bh=hCO/+1HdhTmXE2pidv4fjqsjDWol+E6KwvuLH3E0YXc=;
	b=kVYBk60mxGmGEx3M3jASzNz4VbRymPI0Dxc091Ez50Zq7rFJ/8+h+IPh31FgyKC6lc
	tenP+8kmCEp+mSQB5v8rbqIMEWgwwXflLd0H3Fp99sGYC4lhMvdK+Tb7TJfGokLwH6Mv
	gLOwW5vHxT7F4FhDlqU5pWHivP44uepkkwNt8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=cCvyQbIaqbtxDcViYNofQoBsRXXlLGa8t+7nG0f6uJ2toJ972oPec07AK7v6+Rs8cw
	6qc8rJytXq88M2RPLQsGfEpf6aaWacjiX167tuT90DA0fphGRaamtlI1HH8pxX16UTbA
	HacDJfC8IGpJk+7uAkTCV6dnlM2+7nnC1YOx8=
Received: by 10.101.3.31 with SMTP id f31mr216409ani.133.1299782862461; Thu,
	10 Mar 2011 10:47:42 -0800 (PST)
MIME-Version: 1.0
Received: by 10.90.36.17 with HTTP; Thu, 10 Mar 2011 10:47:21 -0800 (PST)
In-Reply-To: <AANLkTimHHeT60QS=KpUv-6Un=jCKeQjhzOxE6qbE8VnQ@mail.gmail.com>
References: <AANLkTimHHeT60QS=KpUv-6Un=jCKeQjhzOxE6qbE8VnQ@mail.gmail.com>
From: Miguel Landaeta <nomadium@gmail.com>
Date: Thu, 10 Mar 2011 14:17:21 -0430
Message-ID: <AANLkTim=QsGXnjX6Japc-Mx2q4L871Ab_c7UaZQsJJFH@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.169
X-Mailman-Approved-At: Fri, 11 Mar 2011 12:50:31 -0500
Subject: Re: luks and grub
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
X-List-Received-Date: Thu, 10 Mar 2011 18:47:47 -0000

On Thu, Mar 10, 2011 at 12:46 AM, Craig Sparks
<jackie.craig.sparks@gmail.com> wrote:
> Iv been trying to work with micael gorvens luks patches. Has anyone
> had any experience with this? I got his bazaar version of luks3 to
> build but now Im stuck on how to actually install it. There is zero
> documentation provided inside the bazaar directory. Help please?

The last time I used their patches I followed this howto:
http://xercestech.com/full-system-encryption-for-linux.geek

-- 
Miguel Landaeta, nomadium at gmail.com
secure email with PGP 0x7D8967E9 available at http://keyserver.pgp.com/
"Faith means not wanting to know what is true." -- Nietzsche

