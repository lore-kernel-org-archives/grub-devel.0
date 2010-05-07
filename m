Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OAGpa-0005YT-RF
	for mharc-grub-devel@gnu.org; Fri, 07 May 2010 02:14:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OAGpZ-0005WA-4Y
	for grub-devel@gnu.org; Fri, 07 May 2010 02:14:37 -0400
Received: from [140.186.70.92] (port=40742 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OAGpX-0005UI-Qv
	for grub-devel@gnu.org; Fri, 07 May 2010 02:14:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OAGpW-00051s-EA
	for grub-devel@gnu.org; Fri, 07 May 2010 02:14:35 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:37469)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OAGpW-00051n-8a
	for grub-devel@gnu.org; Fri, 07 May 2010 02:14:34 -0400
Received: by vws10 with SMTP id 10so131821vws.0
	for <grub-devel@gnu.org>; Thu, 06 May 2010 23:14:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=TdeycKqzNfwQEvsvkF3lvVTAO/OFjWaowdbvWgFUK9I=;
	b=dbUvkZpR8rEd+3fndA/yaXDuWpD/eOLRrS/fF0QAK0y578Gc+v8GGDuP2Nf57ILrIt
	2hRCPP6DwCrgsOVLrn+nCyQYMZ2cGHoaJnx2g50/WC3RC2/tkyh4+rr2oi4YARREDGkK
	e9jHODbd90PZEm5Tt5TM5MoyTtHxzV69A6qW4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=jvGuQM3ldOpXRlA+qtljxGxCIvZpPPdKA+eMktUxYCqCF9XmTpauwNnrq/kOY0SKFE
	Hf6id0fvVicDsPLy7NuB+SGLRl3UHry9oFVjmwTA0F91WVh+NmjtyCkbwlB9enYDex6C
	rdZrhobpLQTuC9UwRkCGFTkNoFjtWpPv3+3jQ=
MIME-Version: 1.0
Received: by 10.220.158.6 with SMTP id d6mr14512734vcx.158.1273212873717; Thu, 
	06 May 2010 23:14:33 -0700 (PDT)
Received: by 10.220.81.132 with HTTP; Thu, 6 May 2010 23:14:33 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1005051014300.101373@oretfbsg.ybpny>
References: <p2gd019d53c1005050158qe8e19b40xf96805ab877b4d12@mail.gmail.com>
	<alpine.GSO.2.00.1005051014300.101373@oretfbsg.ybpny>
Date: Fri, 7 May 2010 11:44:33 +0530
Message-ID: <n2td019d53c1005062314g4d24bdf7qee8468d31be358d5@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Function parameters support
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
X-List-Received-Date: Fri, 07 May 2010 06:14:37 -0000

On Wed, May 5, 2010 at 11:06 PM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
>
> =A0This is a *great* start, but can you please add support for $* as well=
 as a
> shift operator (though shift is not as useful when there are no looping
> constructs)

shift command is now available in people/bvk/shift-cmd branch.
Support for $* will be added very soon.

> =A0 Also: Do you think there's value in supporting $0, where that expands=
 to
> the function name?

Yes, but IMO it should be expanded to script name in configfile cases
or to simply "grub" in command line.  This is how BASH seems to behave
(i.e, $0 doesn't expand to function name).  I will add this as a
separate patch because configfile command probably needs to be updated
as well.



thanks,
--=20
bvk.chaitanya


