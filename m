Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqAYJ-0007wP-Mf
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 14:57:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqAYH-0007vS-EF
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:57:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqAYG-0007v7-Pm
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:57:25 -0400
Received: from [199.232.76.173] (port=34738 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqAYG-0007v3-ML
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:57:24 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:50934)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MqAYG-0004Y3-7v
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:57:24 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1136164fga.12
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 11:57:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=kDhL8iKi4Y0MgQvBpwNtOSejhbfrwGA2Ejqat81CMsE=;
	b=K4enj2cnl6HssfzR7MlUmeGz5i6fjQ5WQZJl/bXfLcGf1Ef5k06jgiELMS062iDPMN
	Vdcg4eUjPrhrEz5kiry7ZnBo0aVocXx3RF800tJWBZn94+J5jq/jsWPdN9tGvzWU/2Ep
	l8f6B6olZti7xvzTEOacY3Jfz6Eb8rVGkOKLU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=T42piY8swl6XYkaGIJEKAz1X+4GjzRLEPGNMHnwthvgDpBaTfviL2QEe5jsjHinvjf
	E7Bc5Vh0WGKWe1zI0TxTgSF8QuPbF89tPbpe1uLJ3rW+jF0jL8OzwfgTyhNeJs/GRseV
	KIi0kd24hQ6zKQWVawpnETpqigp8uZBJJHMIQ=
MIME-Version: 1.0
Received: by 10.86.220.1 with SMTP id s1mr1196802fgg.50.1253645843392; Tue, 22 
	Sep 2009 11:57:23 -0700 (PDT)
Date: Tue, 22 Sep 2009 19:57:23 +0100
Message-ID: <ad2655cb0909221157q3737703m10b9b5401cc3acc8@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Save boot record before writing to the dest_drive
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
X-List-Received-Date: Tue, 22 Sep 2009 18:57:25 -0000

Hi,

I think this would be a good feature, because if nothing else, I
permits the user to "uninstall grub" if they so wish.
So, if a user has installed Linux, so that their system now dual boots
Windows and Linux, and they then decide to uninstall Linux and return
to a Windows only setup.
It should be possible to return them to a setup that gets them
straight back into Windows, without any boot loader menus from grub.

Kind Regards

James


