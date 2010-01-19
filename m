Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXCVm-0005pO-R8
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 06:44:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXCVk-0005np-KR
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:44:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXCVk-0005nS-06
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:44:40 -0500
Received: from [199.232.76.173] (port=33017 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXCVj-0005nP-QQ
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:44:39 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:64633)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NXCVj-0006Bm-DZ
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:44:39 -0500
Received: by fg-out-1718.google.com with SMTP id 19so263123fgg.12
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 03:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type; bh=wYA7HcUEypxAJn71W1uglFdxwlOoqji7Mz5EuqITfHo=;
	b=WQVlgsmxLLtM5eDLofmqWEG1VCtxkZnMQHsIlEujPMAv2aB+WTIDPBRMMVv5UzevHs
	zqxDpm2/3Np2oM5n1SitKdz62KvZ2L54foNZxUvrr3LEXwjQXwnff6DmISGfRS4pMe6r
	aXC4O8CIFOpXfTqV6LXLyhJ+NR0YE8KYOLlI0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=slIbNHuxseCCGO87W5Obu47jZBtMVkQYc1J5kzmoN8l24KfjoWBHB1dUxOBr/wjWwT
	UdVN7pCq9s7b+OTXxVs6OpTmmQzvtk3yR4L9zwuyb8/LkEv9bShyrm0I+UiSUdMRDJEC
	jnvuYUUSNRsS3urynQOeCcn7Qti2Gs8zzw1+c=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.153.133 with SMTP id z5mr816379hbb.88.1263901478126; Tue, 
	19 Jan 2010 03:44:38 -0800 (PST)
In-Reply-To: <20100119112046.GB5847@riva.ucam.org>
References: <a5d587fb1001181756s3c760998kf6daa4a689cf0fcd@mail.gmail.com> 
	<20100119110753.GA5847@riva.ucam.org>
	<20100119112046.GB5847@riva.ucam.org>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 19 Jan 2010 12:44:18 +0100
X-Google-Sender-Auth: 11c635d62a183d0b
Message-ID: <a5d587fb1001190344k1b21093ch13dbf0d11005f9b0@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fb rotation merge directive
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
X-List-Received-Date: Tue, 19 Jan 2010 11:44:40 -0000

2010/1/19 Colin Watson <cjwatson@ubuntu.com>:
> On Tue, Jan 19, 2010 at 11:07:53AM +0000, Colin Watson wrote:
>> https://launchpad.net/bzr-rewrite
>
> The lp:bzr-rewrite link is pretty stale, BTW; I think

It has 0.5.4 which is also in Debian.

> lp:~jelmer/bzr-rewrite/trunk-mirrorred is the one you actually want (or
> you can use the tarball).
>

Either does nothing. Perhaps they don't support rebasing of branches
which are already merged with trunk.

Thanks

Michal


