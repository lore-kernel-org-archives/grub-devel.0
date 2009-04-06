Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqfx6-0002e8-Dm
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2009 23:56:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lqfx4-0002dk-E1
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:56:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lqfx3-0002dY-E5
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:56:49 -0400
Received: from [199.232.76.173] (port=52593 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lqfx3-0002dV-9E
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:56:49 -0400
Received: from qw-out-1920.google.com ([74.125.92.148]:32541)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dallas.a.clement@gmail.com>) id 1Lqfx2-00058y-UP
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:56:49 -0400
Received: by qw-out-1920.google.com with SMTP id 5so1408519qwf.24
	for <grub-devel@gnu.org>; Sun, 05 Apr 2009 20:56:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/ZiBe07w3A/Q8xSsCrJaG9tXjZJKRsN5q6vSXA2t6rA=;
	b=cSDIdbGpLctOQRxnTl8LHkTsOv8rrUgBDbSSaFUZA5+YBHB37lEJjQMbpOFcqhyYsC
	2Sp1BdCRiuKsm5+jKxtYrOH9ZaDssoSqcMZNppIMUaNp453IMQiUr48hU6bvNUf4YKDb
	HQibg/4UjimS2+PPr+HhSvhpjDfvat1QYPTkY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CDnze20IeSta0/rD/GB6MmvGxoCtfRSVC3LGDd46p0hCVuEru0tQsVSCfC0cJ7EnVz
	fygw7G7YCD8r2jj9am6jTDCIRfPFy5qFxoivsIhOtsRzxVrqnvhQvGM89tugSjN2zFos
	q54grBvZGVmarWeBIsBjzzVDrlfUCpujsRgHE=
MIME-Version: 1.0
Received: by 10.220.94.137 with SMTP id z9mr3226914vcm.52.1238990208335; Sun, 
	05 Apr 2009 20:56:48 -0700 (PDT)
In-Reply-To: <1238989953.32736.27.camel@mj>
References: <801b48df0904052047w45f3de40u752f002c92b09e20@mail.gmail.com>
	<1238989953.32736.27.camel@mj>
Date: Sun, 5 Apr 2009 22:56:48 -0500
Message-ID: <801b48df0904052056n37e19d99y3a57839eaa4042ff@mail.gmail.com>
From: Dallas Clement <dallas.a.clement@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 and network boot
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
X-List-Received-Date: Mon, 06 Apr 2009 03:56:50 -0000

Okay, Thank you for the speedy reply!

On Sun, Apr 5, 2009 at 10:52 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Sun, 2009-04-05 at 22:47 -0500, Dallas Clement wrote:
>> Hello All,
>>
>> Forgive me for asking a newb question, but could someone please tell
>> me how to configure grub2 to do either a TFTP or NFS boot? =A0I am
>> assuming this functionality exists in grub2.
>>
>> I'm working with a 686 processor and a Realtek 8169 PHY.
>
> GRUB2 has no networking support yet. =A0It is planned, but the current
> status is "looking for members": http://grub.enbug.org/Subprojects
>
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


