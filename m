Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ca3lD-0005Pa-9N
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2017 12:04:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36122)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scootergrisen@gmail.com>) id 1ca3lB-0005OU-Gw
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:04:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scootergrisen@gmail.com>) id 1ca3l8-0000kx-7N
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:04:25 -0500
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:35251)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scootergrisen@gmail.com>)
	id 1ca3l7-0000jm-VR
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:04:22 -0500
Received: by mail-lf0-x243.google.com with SMTP id v186so612061lfa.2
	for <grub-devel@gnu.org>; Sat, 04 Feb 2017 09:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=OO5UymJxVt1bNm1oZG1rGbeysMJeUqJZmvjgnrqI+QQ=;
	b=clyCt+4kKCGgK311/EXHwbSBKH/M3YChyevtDMYWL3ueixgSa2zo9fPF1YznqLnMha
	p94MIYmodXzlqI+TJU5U2vKe7DU4LAXpVDIqcUR5wHtCnlgKxZXzR+rulF92OVuOlQ2/
	INnEeCVPqVX9l71iYCWXdqSkhvogNIdnN9502JUl2zltjDqjyWEZV1vnU0Da3jNc+nK5
	ficu6BIAeIBN7zhr/SrnsYsBZOZB//e3aeT+Kgy0vgnRTBEMETqB4KouzsESeZ7n452D
	PTIBnabqp/8lnQTtyrkJlcAV2QFZY/ZXB1+OaMVgzdW+GfCRUEx4T2KnRlBwXCZ0AAnJ
	/l4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=OO5UymJxVt1bNm1oZG1rGbeysMJeUqJZmvjgnrqI+QQ=;
	b=DFvhY3CyEyCnG+PNZLffjiTrV2P28s3bXGEv04MfRRT17r6eFck5Bv+uU7OfOtDSaJ
	K5L5lIu6REKMi7sLQm+zn+OZML0etdLy11aDnNm3o604bG+z/3ioWmTV4z6NF9itJw5+
	P081iPlzr8HyvaNblLFFvzRbkSTNKpSFVtNcgoXnBckHVzPzBAXXIFeGpgRSEr4uAmnU
	n52PbfDUwsFMkOZKB2JhZSpzsgVQDQJxF4gekcUJgjB6d1boa0nFuPzjN5b+GvbMTVBM
	lQz99sOdI+RXiHw4AmD6zDGPkK0YxnxjIalb41NRYNX+38Fvoeb/eY7gihkCgkAFw6ID
	KeEA==
X-Gm-Message-State: AIkVDXKK3o+61b0DYDoeB+/lSyFuUX1+82t2VK2ms3gJI3Dy1GN7ttutir/OO98RnjyD6Q==
X-Received: by 10.25.203.6 with SMTP id b6mr808009lfg.145.1486227860156;
	Sat, 04 Feb 2017 09:04:20 -0800 (PST)
Received: from [10.0.0.3] (0x4dd584bb.adsl.cybercity.dk. [77.213.132.187])
	by smtp.gmail.com with ESMTPSA id
	t126sm8854697lff.31.2017.02.04.09.04.19 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 04 Feb 2017 09:04:19 -0800 (PST)
To: grub-devel@gnu.org
From: scootergrisen <scootergrisen@gmail.com>
Subject: Booting a system in a specific language
Message-ID: <9d85e7be-6172-a3af-7646-bd3dd83256bd@gmail.com>
Date: Sat, 4 Feb 2017 18:04:21 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Icedove/45.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Feb 2017 17:04:26 -0000

I test out different Linux distributions and some distributions offer to 
select language during boot and some does not.

It helps when i can select language and keyboard layout etc. during boot 
so i dont have to change the language etc. from inside GNOME or what ever.

But does GRUB have anything to do about booting a system in a specific 
language or does each distribution modify GRUB to be able to change 
language.

Some distributions seem to be able to change the language of the GRUB 
boot menu and some does not.

