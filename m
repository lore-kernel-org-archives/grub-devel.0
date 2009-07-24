Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUQWc-0006Iy-FZ
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 15:33:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUQWa-0006IW-OU
	for grub-devel@gnu.org; Fri, 24 Jul 2009 15:33:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUQWZ-0006IB-O7
	for grub-devel@gnu.org; Fri, 24 Jul 2009 15:33:48 -0400
Received: from [199.232.76.173] (port=50178 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUQWZ-0006I6-Is
	for grub-devel@gnu.org; Fri, 24 Jul 2009 15:33:47 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:30820)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MUQWZ-0003O6-5f
	for grub-devel@gnu.org; Fri, 24 Jul 2009 15:33:47 -0400
Received: by fg-out-1718.google.com with SMTP id l26so475598fgb.7
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 12:33:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ytjnP3K0QZUbP8JqZoKT0pGBdn6dL95NZfAjOCTuWXc=;
	b=DSkMiIrB9PNTWO3zXRuvMBCk6p/c2OTpkbnGkyhTZhJW4K7ZyND5QgECTukDS/Cd43
	S1913tb8IBRVDti+9FeIv0+ACZPHl8/SglIOHJTOtAJDN01w4NpHc6NbrNfNK+DqQM4C
	8HWyCqm6CeoPn4hDgM8U0/5BTcQ4aQuBKEqio=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	b=EEv0b16BaGaPUzzkQIKPv27RijCGp0K8PSl2Dih8cktRP2kpmSsu7QOt2jiOgzSXin
	KHzhMqEIAamCmuOXHQGlLvAv0k1Mx1CDSelpcY5L0ikgmdtOpERL2Qll63X0zIpq0HKZ
	7BdIarWXTR53D22m/0vL0HQQpXx7kx6HEnLzQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.68.7 with SMTP id q7mr76584fga.3.1248464025358; Fri, 24 Jul 
	2009 12:33:45 -0700 (PDT)
Date: Fri, 24 Jul 2009 21:33:45 +0200
X-Google-Sender-Auth: 9d1db26015a54f97
Message-ID: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Rotated menu on EFI?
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
X-List-Received-Date: Fri, 24 Jul 2009 19:33:49 -0000

Hello

Is there some chance that the grub menu could be drawn rotated on
graphical devices like the efi graphics interface?

Thanks

Michal


