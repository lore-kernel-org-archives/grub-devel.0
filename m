Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QqmSA-0008CC-Mx
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2011 09:34:42 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54073)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1QqmS7-00089c-C3
	for grub-devel@gnu.org; Tue, 09 Aug 2011 09:34:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1QqmS2-0007YE-Gu
	for grub-devel@gnu.org; Tue, 09 Aug 2011 09:34:39 -0400
Received: from mail-iy0-f175.google.com ([209.85.210.175]:52145)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1QqmS2-0007Xr-D2
	for grub-devel@gnu.org; Tue, 09 Aug 2011 09:34:34 -0400
Received: by iyn15 with SMTP id 15so243394iyn.6
	for <grub-devel@gnu.org>; Tue, 09 Aug 2011 06:34:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=y9xl10QHAEyfPui+5+xXn8AL9NkKvGH2f6gMJes6QAY=;
	b=HEDB4GXMYt74M+VSw3Wv3obRYPzKljxz9my7zpJzAYJTzzUZkQdbJW8y/imBjA4CRq
	X3AHdqaHBUF0r+HywuOT1iVBPYnpB3/4zmjlyk2kBGpp7mMPasAX5adc3kZF+s7Cr7PY
	aYPCzATmvQzzeBTKdqhHIp4u3jLjoff6PO6zY=
MIME-Version: 1.0
Received: by 10.42.162.1 with SMTP id v1mr6664363icx.381.1312890878202; Tue,
	09 Aug 2011 04:54:38 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.43.45.134 with HTTP; Tue, 9 Aug 2011 04:54:38 -0700 (PDT)
In-Reply-To: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
Date: Tue, 9 Aug 2011 13:54:38 +0200
X-Google-Sender-Auth: bEcFyRRogZFm9IqU9nY3HLU6Mfc
Message-ID: <CAOfDtXNKngwxUDVVX3QDY8W7gqJNYWOphhGXi2ABqVSWLPjseg@mail.gmail.com>
Subject: Re: getroot for ZFS without libzfs?
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.175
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
X-List-Received-Date: Tue, 09 Aug 2011 13:34:40 -0000

Hi Zachary,

2011/8/8 Zachary Bedell <pendorbound@gmail.com>:
> It appears that existing Grub code already links against libzfs for the b=
enefit of find_root_device_from_libzfs and other functions in getroot.c. =
=C2=A0It also appears that libzfs is not used outside this file. =C2=A0That=
 linkage surprises me a bit as I would have expected GPL Grub linked agains=
t CDDL libzfs to create a problem.

Not really.  This kind of use falls under the system library
exception, see section 1 of the GPL.

>=C2=A0Also libzfs is considered a private API and not intended to be linke=
d against, though admittedly what I propose (reading on-disk structures dir=
ectly) is arguably worse than accessing a private library.

I don't think you can figure out the disks corresponding to a zpool
just by reading disk structures.  You can guess, but only the kernel
knows for sure.

The other API that is available to us is /dev/zfs.  But is that device
meant to be used directly?  How stable is this interface?

--=20
Robert Millan

