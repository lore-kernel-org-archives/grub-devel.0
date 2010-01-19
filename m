Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NX3S0-0007bC-MR
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 21:04:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NX3Ry-0007al-EZ
	for grub-devel@gnu.org; Mon, 18 Jan 2010 21:04:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NX3Ru-0007a9-5U
	for grub-devel@gnu.org; Mon, 18 Jan 2010 21:04:10 -0500
Received: from [199.232.76.173] (port=55276 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NX3Rt-0007a6-Up
	for grub-devel@gnu.org; Mon, 18 Jan 2010 21:04:05 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:53918)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NX3Rt-00016e-LC
	for grub-devel@gnu.org; Mon, 18 Jan 2010 21:04:05 -0500
Received: by fxm28 with SMTP id 28so1571984fxm.26
	for <grub-devel@gnu.org>; Mon, 18 Jan 2010 18:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=1/FBEA1mfmUkT2b/r0wV8EH60aTQIM4sDjgXIlXelZI=;
	b=pjHTcKho6EJhPeGFtKE7KrF16i8AoML/SoCs117jXakW83fDCIDVYEYv41wvIkH4i8
	FbG75SoMmk1sA5t+xQhJH/BBQPQMJs7MbeHuZ8Ky4RAgKRIxq9qRFH/JAV7kUrJrCyxY
	34wiQU5+VsOQgRp+fqtoQlb262cpX2fqaBDYk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=CnadG+YMG6DJ9hRJFQQR8R6dZ696bftrBrhau95BKmTZeUKkt2ZrkiezEbAF4rnen8
	GmUAoRfMtWPPiX1PY30ItovdMfvTv/J3syNfRrqF1rfJNED3t4z4mPSA1Guk5JiadWKi
	GqSo+PRWrlwGZUwu80LdYmgziXlNI08vPoiH4=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.136.133 with SMTP id h5mr707099hbh.126.1263866644235; Mon, 
	18 Jan 2010 18:04:04 -0800 (PST)
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 19 Jan 2010 03:03:44 +0100
X-Google-Sender-Auth: 7b53dbe8b16d7abe
Message-ID: <a5d587fb1001181803w1069cf61p5010e3782dc10a2d@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub-mkrescue no longer supports adding extra files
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
X-List-Received-Date: Tue, 19 Jan 2010 02:04:10 -0000

Hello

in the past grub-mkrescue allowed for adding files into the rescue medium.

This is no longer supported which I find quite annoying. The rescue
image does not support any font and I cannot put any menu on it.

It would be nice if the overlay functionality could be restored.

Thanks

Michal


