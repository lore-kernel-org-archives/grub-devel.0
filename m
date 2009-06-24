Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJLVT-0004fD-VX
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2009 01:58:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJLVS-0004eo-1q
	for grub-devel@gnu.org; Wed, 24 Jun 2009 01:58:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJLVN-0004eE-5f
	for grub-devel@gnu.org; Wed, 24 Jun 2009 01:58:49 -0400
Received: from [199.232.76.173] (port=60859 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJLVM-0004eB-Vp
	for grub-devel@gnu.org; Wed, 24 Jun 2009 01:58:45 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:48957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MJLVM-0003MN-HP
	for grub-devel@gnu.org; Wed, 24 Jun 2009 01:58:44 -0400
Received: by pxi6 with SMTP id 6so472898pxi.14
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 22:58:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=P8PjGyZK7ENc8TTUmDTpU56lfRqoL1w7lxXGi+4sXIc=;
	b=F5gzd+IdGsuDoXRJY1+k+GeacTpejDy4o3Z5qHCNXCo76UzT/UluvS/kQVhxWt0dFG
	hhNQDPf8ieO4EIXE6TBbsfPOJXLqAqPRj3lO2Y+b5aIiD+YLomnsgKzyHl6MArBNZoNo
	W4tU583VsSag4mr2uCcnhxqzB3GYRP3nPe6qI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Yy9V4rCapB+qFKTEZRmc9ZeZkeHSBDD3lWpSNOc8NCRFODrZaWRx1qDExjgI/orG9M
	lOo6pOsqEdkkTCPzMNdRgQN5Iwnw8jKJ0p3qcb5McTuCi1alPDbqAopzYirYo3K+ifzT
	jy/KtJ0dftKIR1yh28kkbJ6mJbBQtrhdObQY0=
MIME-Version: 1.0
Received: by 10.115.92.8 with SMTP id u8mr1400363wal.152.1245823123252; Tue, 
	23 Jun 2009 22:58:43 -0700 (PDT)
In-Reply-To: <ca0f59980906232141i648c03a6s3ac92863b51e807b@mail.gmail.com>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<ca0f59980906221149r57871fa8t42552bedcffc40f8@mail.gmail.com>
	<1245697145.1926.11.camel@mj>
	<ca0f59980906221215v62b5cdf9x2dfd1a95ca5abcd8@mail.gmail.com>
	<1245698882.24040.1.camel@mj>
	<ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
	<1245701210.2754.12.camel@mj>
	<ca0f59980906230227y723b12afw8c825a7dbb160cf3@mail.gmail.com>
	<1245795036.3204.26.camel@mj>
	<ca0f59980906232141i648c03a6s3ac92863b51e807b@mail.gmail.com>
Date: Wed, 24 Jun 2009 13:58:43 +0800
Message-ID: <ca0f59980906232258h5f906c67n93b5609991450fc4@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636458066b6f4d3046d11ccc0
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Wed, 24 Jun 2009 05:58:50 -0000

--001636458066b6f4d3046d11ccc0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

Oh, found a small bug in the previous osdetect.lua, here is an updated version.

-- 
Bean

--001636458066b6f4d3046d11ccc0
Content-Type: application/x-gzip; name="osdetect.gz"
Content-Disposition: attachment; filename="osdetect.gz"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fwbmx5h82

H4sICILAQUoAA29zZGV0ZWN0Lmx1YQCdVllv4zYQfrZ+xVRFACuRJed46B7ZwptrDeSCj6ZBtwgo
ibaJyqRBUvamRfvbOyQlW46drNsgiTTizDffDIcz/PGHvCBeq4W/cCZmz5KNJxqaZwEctdvvAC4l
pdAXI70gksKlKHhGNBM8hC5Po9Lwqjf8DEzByCirUvk9PIsCUsJB0owpLVlSaApMA+FZLCRMRcZG
z8YevyEulaAnFDSVUwViZIWr2yFcUU4lyeG+SHKWwjVLKVcUiIKZ+aImNIPE4hiL1wlThusS5lQq
lOG48lEChiCkAWkSbZhLEDNjFyDdZ8iJXpm+DHsVXQaMW8yJmGEkE4TC2BYszyGhUCg6KvLQmKIy
PHQHX+6GA+jcPsJDp9fr3A4eP6CynghcpXPqoNh0ljNExngk4foZaRuEm4ve2Rc06XzuXncHj0ge
LruD24t+Hy7vetCB+05v0D0bXnd6cD/s3d/1LyKAPjW0qGX/empHdncwfRnVhOWqCvgRN1QhuzyD
CZlT3NiUsjlyI5Bi7Xx/0wwIyQUf2zBtApFUdwRc6BAUkvs40Xr2Po4Xi0U05kUk5DjOnbGKP1ki
3qjgqdkaoLyYPmV0juvQdM8QRiqEomBZ4AHkIkUOUgi9FDTTOV1KCjc6XYl/UMlpruAU/vr7xccn
9IXf297y+zqNEcuRBCdTahxXOmXFePZTVXmnYOqFj6Mp0enEGYXgz6c548Wfe61mtB/4DoWNoFmZ
/XMKnOWBSTG3iwCaJDmNGCZH4qEt2YeVo6DUWgugJhzAodWgPPPc/83YlJD6ydlAc8SksvuUCp7V
wySHIZAj/DvGv5MQEpQTlBOUkxMX/brORhJKbL+5lx0Ee9HP+NwPysdeyz3LpKyjbyA5ertBSaoL
yfHMH8InxA3MMWqSIyMclcKxEY5L4QQ+osvgwypfpriQgt/0IYqgLEZ884PYx2VXYEbBKm5qfeXp
hDCeC2Ia4MGhMbI1Cna7PVsDY1kkkamwJ/oNmw00LZixT/BlOpZ+CGuf4iTN/FqpVIj+A+OZWCj4
BWEIVNYmnFzRNz1xnWdrfrjG9kBTHaVi6odeo9GAdRJYmOxNEreDGKdMO/71Hlz8OxFZOOsYn9b1
Wx7e/RTfXOyEykSknlU9PsSe4qh61cdNv3V+198J3B0g62AbkplZu0LZ3S2ztS3psSsuFU0Y12vu
dihFM8ATlUFc94KLZSPxlxpPdo3PS02HUrrcjO1z/7yKzS7a6Gpdc/n6oopXTbDWtbANtjd7oOlT
tQ5Ya1tVFzRDjSEjbB41tEx4DdfDsFi1xCPdWFK/xnb8DWyaSuDf2O9e4+08erghJpW5NXbpKTt7
6wVUpW2DPh0Ou+enVsNML5sDXPCR0PfrwXHfgg9+xKbjqgrQmdM05L/y8j3eCcJr7FaaDseYvMTa
mcQ24//m/n+73u523dCkwvT+hqVCsuxpigWMc8fVBdo73dAdguANRR8UDq6c+jUr42ztx9Wj1W46
9RbeJO39mVZzrBritZnW3pztmL6yuO1sWZ0idwJmROLythtKdbfyo/3QTlV0u7yfrMyqGwp2TWhq
gecrQZ4rhQBH6cnaBWaD63rzuLM39rIzutWtuVymuoZo9Vedprom1oTA+xeGFRui/gwAAA==
--001636458066b6f4d3046d11ccc0--


