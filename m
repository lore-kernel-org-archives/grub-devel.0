Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SLVdS-00031T-QZ
	for mharc-grub-devel@gnu.org; Sat, 21 Apr 2012 04:25:38 -0400
Received: from eggs.gnu.org ([208.118.235.92]:32790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1SLVdQ-00031N-FX
	for grub-devel@gnu.org; Sat, 21 Apr 2012 04:25:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1SLVdO-0007hl-R1
	for grub-devel@gnu.org; Sat, 21 Apr 2012 04:25:36 -0400
Received: from mail-vb0-f41.google.com ([209.85.212.41]:36834)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1SLVdO-0007gn-JS
	for grub-devel@gnu.org; Sat, 21 Apr 2012 04:25:34 -0400
Received: by vbbey12 with SMTP id ey12so8641831vbb.0
	for <grub-devel@gnu.org>; Sat, 21 Apr 2012 01:25:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=u2sKCQyKsv/jaJM6iD16N3bvEB/z2oPE71jHs06csio=;
	b=GTgA5XZ7a5tBytMMdNkHGdNOu3uLoZvyZPGL0p/uYFWENru3s3dsn1fVuCevknwC3c
	PTS7LMeRBcddGWrbfL/1A5UbceiiMOSs+ZNm3iKJBDTAXVpPO1CRH7F7rYLQEoRIFHfT
	7kUfSobrBd27jcQO+I/gB/9tE0Jp+vs7u4U9kDepWzic8kKsqmuRTqP6eFDVCghRAFIf
	SX9oCDD3GRcWzxxaqVfIl0bGcEp062YV9hQBjHCHWrQdIrE8g9OwDKMJvApDsFNoEULv
	cK6D0v/ovBz1pF5atJmEgvDX/Yhahc8Q1xgMihUaWOQnEztfr0lYU1AUhv2OUsFYfBBm
	BU0g==
MIME-Version: 1.0
Received: by 10.52.36.233 with SMTP id t9mr5414433vdj.70.1334996731798; Sat,
	21 Apr 2012 01:25:31 -0700 (PDT)
Received: by 10.220.189.204 with HTTP; Sat, 21 Apr 2012 01:25:31 -0700 (PDT)
Date: Sat, 21 Apr 2012 10:25:31 +0200
Message-ID: <CAD40709DOSPw5buAifj-84gtkzghHqzrM_4AZ0eifcwZGk0+xQ@mail.gmail.com>
Subject: Are Memory Maps sorted?
From: AlfaOmega08 <alfaomega08@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf307ca3caf9a61504be2c2539
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Sat, 21 Apr 2012 08:25:37 -0000

--20cf307ca3caf9a61504be2c2539
Content-Type: text/plain; charset=ISO-8859-1

Well, just as in the Subject, can we assume that Grub2 Memory Maps that the
OS finds in the Tags are always sorted from the lowest base address to the
highest?

Can we also assume that they do not overlap?

I already noticed that on many (read "all I've been able to test on") PCs
the memory maps will contain holes, zones of memory which use is unknown.
Can this be considered a bug?

Thanks.

--20cf307ca3caf9a61504be2c2539
Content-Type: text/html; charset=ISO-8859-1

Well, just as in the Subject, can we assume that Grub2 Memory Maps that the OS finds in the Tags are always sorted from the lowest base address to the highest?<div><br></div><div>Can we also assume that they do not overlap?</div>
<div><br></div><div>I already noticed that on many (read &quot;all I&#39;ve been able to test on&quot;) PCs the memory maps will contain holes, zones of memory which use is unknown. Can this be considered a bug?</div><div>
<br></div><div>Thanks.</div>

--20cf307ca3caf9a61504be2c2539--

