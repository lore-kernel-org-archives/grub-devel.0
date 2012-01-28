Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RrDCx-0006J0-A0
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2012 13:41:03 -0500
Received: from eggs.gnu.org ([140.186.70.92]:44239)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RrDCv-0006FP-78
	for grub-devel@gnu.org; Sat, 28 Jan 2012 13:41:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RrDCt-0000cD-Q7
	for grub-devel@gnu.org; Sat, 28 Jan 2012 13:41:01 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:46293)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RrDCt-0000c6-IG
	for grub-devel@gnu.org; Sat, 28 Jan 2012 13:40:59 -0500
Received: by iadk27 with SMTP id k27so4414726iad.0
	for <grub-devel@gnu.org>; Sat, 28 Jan 2012 10:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vanadac.com; s=google;
	h=mime-version:x-originating-ip:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=cVhhQRDFS2XF1dKzq1rEcv1fgJX4sgzDfs9KQlJsNQs=;
	b=fqIgk+uetJeTaqZnFwMteUA6+7lksNTY5cK7pCde6mmaCvFD2YW5Nk7+e6oRLkhRB3
	2azdhCEvchVrEyWGgkk0/g4es0a0DoykoZUN/xPR3CAkXIVa2bvDjYjvtW/0zlbxr0r+
	gTVrEKuZEQmP7DLUYgSXqZL8odFl1t5sqXs5o=
MIME-Version: 1.0
Received: by 10.50.155.193 with SMTP id vy1mr11523725igb.14.1327776058703;
	Sat, 28 Jan 2012 10:40:58 -0800 (PST)
Received: by 10.50.34.225 with HTTP; Sat, 28 Jan 2012 10:40:58 -0800 (PST)
X-Originating-IP: [99.74.253.20]
In-Reply-To: <4F23EF3C.9050407@gmail.com>
References: <A304D3F4-D71E-4B50-AF4C-3008327FE7A9@gmail.com>
	<4E838F85.6060001@gmail.com>
	<1326973014.6387.224.camel@watermelon.coderich.net>
	<4F1C1ABD.1010303@gmail.com>
	<C2AFC8B8-54EC-4D2C-824D-C01B2070DBF6@gmail.com>
	<1327719035.9477.68.camel@watermelon.coderich.net>
	<4F23EF3C.9050407@gmail.com>
Date: Sat, 28 Jan 2012 12:40:58 -0600
Message-ID: <CAPbcu1N9o_hFHV0Fy2woe-jqLf45g45eascNKz4F137XZCcUdg@mail.gmail.com>
Subject: Re: [Patch] Robustly search for ZFS labels & uberblocks
From: Darik Horn <dajhorn@vanadac.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.169
Cc: Richard Laager <rlaager@wiktel.com>, Zachary Bedell <pendorbound@gmail.com>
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
X-List-Received-Date: Sat, 28 Jan 2012 18:41:02 -0000

2012/1/28 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>
> I already commented on 10_linux.in changes. They are pretty sloppy. (most=
ly
> is "it works for me and I don't care about other legitimate configs")

How do you want these things changed?  I searched the email archive
and couldn't find where you gave an example of another legitimate
configuration, or suggested to how improve any of the related
submissions by Robert Millan, Richard Laager, or Zachary Bedell.

Keep in mind that ZoL cannot resolve the grub mdnobj number, or use
the Solaris bootpath or devid.  The only thing that matters on the
Linux command line is the pool name, and everything else is for
interface compatibility with Solaris.

Also note that this code is in the latest ZFS patch:

  if (strcmp (name, "mirror") && !sscanf (name, "mirror-%u", &dummy)
    && !sscanf (name, "raidz%u", &dummy)

That format doesn't match the `zpool status` output on my current
Solaris and Linux computers.  The vdev names now have the RAID level
number and a dash character like this:

  raidz1-0
  raidz1-1
  raidz2-0
  raidz3-0

Additionally, OpenIndiana currently changes an unqualified `zpool
create tank raidz ...` into "raidz1".

--=20
Darik Horn <dajhorn@vanadac.com>

