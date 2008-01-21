Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH0pk-00058C-PO
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 12:53:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH0pi-000550-Qt
	for grub-devel@gnu.org; Mon, 21 Jan 2008 12:53:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH0pe-0004yf-TC
	for grub-devel@gnu.org; Mon, 21 Jan 2008 12:53:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH0pe-0004yJ-Pm
	for grub-devel@gnu.org; Mon, 21 Jan 2008 12:53:14 -0500
Received: from rv-out-0910.google.com ([209.85.198.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mathias87@gmail.com>) id 1JH0pd-0007Sc-Nm
	for grub-devel@gnu.org; Mon, 21 Jan 2008 12:53:14 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3101878rvf.6
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 09:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=QVZIBZS2ur6fE0l/WOKarotOEuM4tc1bh4GRdqq0crA=;
	b=QVEugs2Kb9b91ZeCPaCjGEvIEwcTBU432EhtVvH17nXt3uX/Etn2VctHxcBVeh0hVE15FEt3qa9Z/1jPov9Zo+D+CkwQhi4SLVo7wOIEEvvMvuMBbCJXgEXcXSUndj/vsrzg+1J8PrYgCl67b70/TyzYIf3cLu/j5PTsKT000ho=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=EThl57kn/VwTqNq/EbyvtD6FQaEwbimi72iR57VbeV3xVD5qLsGeRaKPzRj6fHXefrO25QIym5z9unPkZawhcescxDuDptSmDQrJV1RTRFwejZSPmhb2RE5gGERcoplDZtZ0fhiWDPtiYUmvW2M6IRnr9tHM61p1+2ROtxF9920=
Received: by 10.141.15.19 with SMTP id s19mr4640618rvi.161.1200937988390;
	Mon, 21 Jan 2008 09:53:08 -0800 (PST)
Received: by 10.141.162.14 with HTTP; Mon, 21 Jan 2008 09:53:08 -0800 (PST)
Message-ID: <372630030801210953w4a6537f6nfdf7dd53ee096324@mail.gmail.com>
Date: Mon, 21 Jan 2008 18:53:08 +0100
From: "=?ISO-8859-1?Q?Mathias_H=E4llman?=" <mathias87@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Wrong prefix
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
X-List-Received-Date: Mon, 21 Jan 2008 17:53:19 -0000

Hi
I got the latest version of grub2 from the cvs repository, built it,
and installed it. Then I edited grub.cfg and ran grub-install
succesfully.
Now when I boot, the prefix is wrong. It is always set to
(hd0,6)/grub, while I want it to be set to (hd1,6)/grub.
I have also tried editing devices.map, but this doesn't help.
I've installed grub on the mbr of (hd0), and I have the boot partition
on (hd1,6). (hd0,6) does not exist.
Anyone know how to fix this?
Thanks!
/Mathias


