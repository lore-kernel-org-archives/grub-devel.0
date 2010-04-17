Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O385v-0006Oz-Hq
	for mharc-grub-devel@gnu.org; Sat, 17 Apr 2010 09:29:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O385t-0006Oq-Ae
	for grub-devel@gnu.org; Sat, 17 Apr 2010 09:29:57 -0400
Received: from [140.186.70.92] (port=33046 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O385r-0006Oi-Qg
	for grub-devel@gnu.org; Sat, 17 Apr 2010 09:29:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O385q-00008Z-AF
	for grub-devel@gnu.org; Sat, 17 Apr 2010 09:29:55 -0400
Received: from mail-pz0-f198.google.com ([209.85.222.198]:51948)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O385q-00008N-4W
	for grub-devel@gnu.org; Sat, 17 Apr 2010 09:29:54 -0400
Received: by pzk36 with SMTP id 36so2889175pzk.24
	for <grub-devel@gnu.org>; Sat, 17 Apr 2010 06:29:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=egDQxmRGN1K+9vwt2ZGWSzLvA+fsRNcoXvFuX0luJg4=;
	b=vIwH//YFi9gxKSJbpAlmAZWBsGaPy0dxzq+Qp1G85Tz1AR0cPYYx8Ypk0N/pdIM3sd
	J4754236HN+wBLNEL3G24CVbGGhMtNBwXn3ZpQ81bNMwL18/rund//mb5NtXZOxVx1+T
	MIgFnTlnCA5V+gvYB0eHs+CVUU+/2vFjN+chI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=egORQa1kcVCHawYZq8wYIGt9wkqvn6PoMGOATKucDh5IdU5REdyoEpdfq/EXR8DOYo
	UPTydU0uNnioRNQPVbLgiYo/gwB293ygSgAMd3la1iFk+Kxww0cAcybVp4idIm5qvkFf
	Y4qN7mz16GdvyqDMcfmV2Sr0FMv3UfqOVeZw8=
MIME-Version: 1.0
Received: by 10.142.156.10 with HTTP; Sat, 17 Apr 2010 06:29:52 -0700 (PDT)
In-Reply-To: <m2pf3566d61004170249kea344223jadce58882e23ac42@mail.gmail.com>
References: <m2pf3566d61004170249kea344223jadce58882e23ac42@mail.gmail.com>
Date: Sat, 17 Apr 2010 18:59:52 +0530
Received: by 10.143.153.28 with SMTP id f28mr1416553wfo.330.1271510992228; 
	Sat, 17 Apr 2010 06:29:52 -0700 (PDT)
Message-ID: <v2gd019d53c1004170629i3d3fe15ex53cfdc9555e2f633@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: where i can find the GRUB design document
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 17 Apr 2010 13:29:57 -0000

On Sat, Apr 17, 2010 at 3:19 PM, Bai Shuwei <baishuwei@gmail.com> wrote:
>
> =A0 =A0I =A0want to know the GRUB architecture and the source files
> relations, and want to know more information on GRUB implementation.
> So does some design documents are avaliable? Thanks ALL
>


There is no definitive design document for GRUB. Some docs are
available on GRUB wiki, http://grub.enbug.org/FrontPage

Learn as you go (i.e., fixing issues one by one, getting to know the
code, etc.) is a good approach.



--=20
bvk.chaitanya


