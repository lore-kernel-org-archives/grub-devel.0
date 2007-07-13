Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I9JuB-0008HO-GY
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2007 08:05:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I9JuA-0008FW-5X
	for grub-devel@gnu.org; Fri, 13 Jul 2007 08:05:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I9Ju8-0008CY-GR
	for grub-devel@gnu.org; Fri, 13 Jul 2007 08:05:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I9Ju8-0008CK-D2
	for grub-devel@gnu.org; Fri, 13 Jul 2007 08:05:48 -0400
Received: from wa-out-1112.google.com ([209.85.146.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1I9Ju7-0001Pz-Sl
	for grub-devel@gnu.org; Fri, 13 Jul 2007 08:05:48 -0400
Received: by wa-out-1112.google.com with SMTP id k34so523424wah
	for <grub-devel@gnu.org>; Fri, 13 Jul 2007 05:05:47 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=lkVvnA+fReljIWbSXEu0CZtfKwjoZ6Ys+G7w6gEVydLQVWCuEjzcbojIqDNEbN6bnXY9mbHPd7jn982jq0I3dLCsqsAiocVSvei/+vK+y8FrZgBPRxbHHYBay7wjbL1dirRvJxr9FcXPf+xGHnZ0j7jNraq9OZFUFbNNBM3taA8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=EBB/ditQDjoNgHtr7pSI+N2gl3mpH/3A1J+nQZT6leljWa/gnoS8I4gBrn7WLtec+49DTrtp5qjAH8ZBdOkx7Uz98vzY8aF6nUlm4VwTRPVIib4jJ6qUIUciXfheLJxlbssVS4CWOYdmEQPlCd3g219upKOwvWo3ppJb/zykVTM=
Received: by 10.114.108.15 with SMTP id g15mr1568509wac.1184328346971;
	Fri, 13 Jul 2007 05:05:46 -0700 (PDT)
Received: by 10.114.196.5 with HTTP; Fri, 13 Jul 2007 05:05:46 -0700 (PDT)
Message-ID: <b6a2187b0707130505h49c0bc03xc6a766009b8a03f1@mail.gmail.com>
Date: Fri, 13 Jul 2007 20:05:46 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: grub2 can't boot without active partition on Intel DG965RY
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
X-List-Received-Date: Fri, 13 Jul 2007 12:05:50 -0000

I've used grub2 on many Lenovo notebooks and Dell servers without any
problem, but on the Intel DG965RY motherboard, it can't see the grub
menu if the grub disk partition is not made active. Error is not boot
device found. Simply activating the partition (fdisk -> select "a" to
activate) would boot just fine.

On other systems, active partition is not needed, and the same USB
device can boot fine.

Is this a known problem?

I'm using latest grub from CVS. July 03 2007.

Thanks,
Jeff.


