Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvFlB-0001hJ-EI
	for mharc-grub-devel@gnu.org; Sat, 18 Apr 2009 14:59:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvFl9-0001gv-Fy
	for grub-devel@gnu.org; Sat, 18 Apr 2009 14:59:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvFl8-0001gj-TK
	for grub-devel@gnu.org; Sat, 18 Apr 2009 14:59:26 -0400
Received: from [199.232.76.173] (port=60383 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvFl8-0001gf-IT
	for grub-devel@gnu.org; Sat, 18 Apr 2009 14:59:26 -0400
Received: from ey-out-1920.google.com ([74.125.78.149]:3753)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LvFl7-0004UB-SA
	for grub-devel@gnu.org; Sat, 18 Apr 2009 14:59:26 -0400
Received: by ey-out-1920.google.com with SMTP id 13so243311eye.24
	for <grub-devel@gnu.org>; Sat, 18 Apr 2009 11:59:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=dNFLVz5KdFqhx0eHaQ5rzW8gl6Wl0QH2JcOlziAdw1c=;
	b=Enx+kvqWAEQ3s3bEQXpSLnocj/jUiBPpTlVia8a+ymV1MsmDDwEOqm/uNIBngsl2z6
	xcouqVxq4c4cxTfwoLtmnZemsSrrmP61UI64yNcHAEO+raexle0ZkBW4BwZSL1rALHq/
	czuGe6R5XRKGGAzNQrgqCP1EXeMK0cKoLqjlw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=HQLI7QTaBhPE7f4e8nKIpHCWRrUg74jcu24xpRuPzlOQy2d/UltSt5Dy34yCndNy1a
	R6gFgl681sa976vgYBGglXsaGyENuf0ZrD6Nw0ydGCUbgOkO0eAq4PM/KRcrhORrJ9d/
	DJgPDEC2UjsI0Nbcxd9A0n7wPiOFKBS39Reto=
MIME-Version: 1.0
Received: by 10.210.92.8 with SMTP id p8mr3187978ebb.92.1240081164623; Sat, 18 
	Apr 2009 11:59:24 -0700 (PDT)
Date: Sat, 18 Apr 2009 20:59:24 +0200
Message-ID: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c14184f5e780467d8e5fc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] bless command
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
X-List-Received-Date: Sat, 18 Apr 2009 18:59:27 -0000

--0015174c14184f5e780467d8e5fc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello, due to request by ams I wrote this. It's an analog of "bless" command
available under OSX rewritten using grub2 fs functions and according to
apple specification of hfs+ on-disk format. This command only update the
blessed folder on a partition it doesn't change which drive is used for
booting. The later will be a separate command. Also you can choose which
volume to boot from by holding option key. Syntax:
hfspbless <DIRECTORY>
It works only on HFS+ volumes. Also due to the lack of hardware I wasn't
unable to test this "in vivo"

--0015174c14184f5e780467d8e5fc
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello, due to request by ams I wrote this. It&#39;s an analog of &quot;bles=
s&quot; command available under OSX rewritten using grub2 fs functions and =
according to apple specification of hfs+ on-disk format. This command only =
update the blessed folder on a partition it doesn&#39;t change which drive =
is used for booting. The later will be a separate command. Also you can cho=
ose which volume to boot from by holding option key. Syntax:<br>
hfspbless &lt;DIRECTORY&gt;<br>It works only on HFS+ volumes. Also due to t=
he lack of hardware I wasn&#39;t unable to test this &quot;in vivo&quot;<br=
><br>=A0<br>

--0015174c14184f5e780467d8e5fc--


