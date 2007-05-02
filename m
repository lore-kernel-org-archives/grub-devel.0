Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hj2ap-0008E1-2Z
	for mharc-grub-devel@gnu.org; Tue, 01 May 2007 20:21:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hj2an-0008Di-Ba
	for grub-devel@gnu.org; Tue, 01 May 2007 20:21:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hj2am-0008DW-Oa
	for grub-devel@gnu.org; Tue, 01 May 2007 20:21:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hj2am-0008DT-Hu
	for grub-devel@gnu.org; Tue, 01 May 2007 20:21:12 -0400
Received: from mu-out-0910.google.com ([209.85.134.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blastwave@gmail.com>) id 1Hj2UQ-0000zl-6d
	for grub-devel@gnu.org; Tue, 01 May 2007 20:14:38 -0400
Received: by mu-out-0910.google.com with SMTP id w1so2214882mue
	for <grub-devel@gnu.org>; Tue, 01 May 2007 17:14:36 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:reply-to:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=W/D4/FNzM3hOGb3zPSsJikzNzuzwPWa3Ms5lOCtRO0EV0qL2iSDOi8UhKVvS7MprFkO4MEA0fvt2wSHOs2rRm2MvFxT3pylkneWsxb125o9hQ9K0lq6QZ9KUv/R1VWOjVp4KP2Mhv1xM/Jtua1TG6U1ZTuikXpxpRIkgPckADnc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:reply-to:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=M+muuX81E46VleZdhPn8btVSUqhQn6E3h3JuhLYZS3ZJCNi6YUoqtMJoTAvi2HFz46Fuo8LxQpZiENtzCXSik2ITRs46IE8fhfsnYwwIf/JwmmKCwzr1P7oG6xomM3H8h0tzSQsg4z6fq95e4JBuZFrCEl/ZrSAp2pn2aWCNJ1Y=
Received: by 10.82.146.14 with SMTP id t14mr209492bud.1178064875994;
	Tue, 01 May 2007 17:14:35 -0700 (PDT)
Received: by 10.82.98.9 with HTTP; Tue, 1 May 2007 17:14:35 -0700 (PDT)
Message-ID: <a6265da20705011714s93c749dh46e9fb55e4c1fa10@mail.gmail.com>
Date: Tue, 1 May 2007 20:14:35 -0400
From: "Dennis Clarke" <blastwave@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: configure and make and then what ?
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
X-List-Received-Date: Wed, 02 May 2007 00:21:13 -0000

Deal GRUB2 folks :

    I fetched the current CVS and then performed the configure and
make with success. Somehow "make install" seems not quite right.  I
want to bring GRUB2 over to my tftp server and then use PXE boot to
fetch the grub2 binary as well as whatever else is needed. I have two
files that seem to be woefully small :

foo:~/build/grub2$ ls -lap pxeboot.exec pxeboot.img
-rwxr-xr-x 1 sysadm sysadm 1617 2007-05-01 19:19 pxeboot.exec
-rwxr-xr-x 1 sysadm sysadm 1024 2007-05-01 19:19 pxeboot.img

so then ... what do I do with grub-mkimage or grub-setup or what ?
The INSTALL docs seem generic and .. not quite right.

Dennis


