Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dOsUz-0008W8-3Q
	for mharc-grub-devel@gnu.org; Sat, 24 Jun 2017 17:21:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57132)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <far@illumenos.com>) id 1dOqQe-0005hN-R4
	for grub-devel@gnu.org; Sat, 24 Jun 2017 15:09:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <far@illumenos.com>) id 1dOqQa-0001tV-RH
	for grub-devel@gnu.org; Sat, 24 Jun 2017 15:09:08 -0400
Received: from mail.illumenos.com ([46.101.240.157]:50588)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <far@illumenos.com>) id 1dOqQa-0001sN-GL
	for grub-devel@gnu.org; Sat, 24 Jun 2017 15:09:04 -0400
Received: from [192.168.1.33] (217-162-97-158.dynamic.hispeed.ch
	[217.162.97.158]); 
	by mail.illumenos.com (OpenSMTPD) with ESMTPSA id 334ead86;
	TLS version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-SHA bits=256 verify=NO; 
	Sat, 24 Jun 2017 19:09:00 +0000 (UTC)
Content-Type: multipart/signed;
	boundary="Apple-Mail=_9EB954FA-2A4D-4753-A927-47B5F0F98293";
	protocol="application/pkcs7-signature"; micalg=sha1
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.6\))
Subject: Re: Possible regression in e2fsprogs-1.43.4
From: Felipe A Rodriguez <far@illumenos.com>
In-Reply-To: <20170623232935.13fa4688@leda>
Date: Sat, 24 Jun 2017 21:08:46 +0200
Cc: Theodore Ts'o <tytso@mit.edu>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	linux-ext4@vger.kernel.org
Message-Id: <048DD704-9937-4E2F-9BBD-2430CB734E2D@illumenos.com>
References: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
	<20170623195318.cfs4ftpmy5nhcccy@thunk.org>
	<20170623232935.13fa4688@leda>
To: Christian Hesse <list@eworm.de>
X-Mailer: Apple Mail (2.1878.6)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 46.101.240.157
X-Mailman-Approved-At: Sat, 24 Jun 2017 17:21:43 -0400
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
X-List-Received-Date: Sat, 24 Jun 2017 19:09:10 -0000


--Apple-Mail=_9EB954FA-2A4D-4753-A927-47B5F0F98293
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Jun 23, 2017, at 11:29 PM, Christian Hesse <list@eworm.de> wrote:

> Theodore Ts'o <tytso@mit.edu> on Fri, 2017/06/23 15:53:
>> +grub-devel
>>=20
>> On Sat, Jun 10, 2017 at 04:00:20PM +0200, Felipe A Rodriguez wrote:
>>> Upgrading from e2fsprogs-1.42.13 to e2fsprogs-1.43.4 causes the boot
>>> loader to fail (unknown filesystem error) on the x86_64 VM I use for
>>> initial testing.  I traced the problem to changes in the e2fsprogs
>>> configuration file which now sets 64 bit flags.  I tried upgrading
>>> to GRUB 2.02 but that did not resolve the problem.  Reverting the
>>> changes per the patch below fixes the problem. =20
>>=20
>> Hmm, my laptop has been using a file system with the 64-bit feature
>> enabled for quite some time, and my Debian Stretch system has been
>> using Grub 2.02 to boot my system without any difficulties.
>>=20
>> I've done a quick check of the Debian patches and none of them seem =
to
>> modify Grub's ext2/ext4 file system implementation.  So I don't know
>> what to tell you.  Are you sure you properly reinstalled grub on the
>> boot device after you upgraded to grub 2.02?
>=20

Yes.  I did not upgrade the test VM directly.  I replaced GRUB 2.00 with =
2.02 in my build automation which creates an installer ISO.  =
Installation onto the VM is also largely automated.  GRUB 2.02 (and =
2.00) work fine if I revert the config file to that in 1.42.13. =20

To be clear:  I don=92t believe any of the code changes between 1.42.13 =
and 1.43.4 cause this issue.  The problem arises from just the changes =
in the built-in default configuration file that gets installed.  A =
distro that uses its own custom configuration file may not encounter =
this issue.  =20


> Grub should be fine, however syslinux still suffers issues with 64-bit
> feature. Possibly you use a chain to load syslinux first, grub second?

Yes, my test VM is configured to chain load GRUB from Syslinux =
(ISOLINUX).  I don=92t recall whether I tried booting directly into GRUB =
so I will test that tomorrow.





Regards,

Felipe


--Apple-Mail=_9EB954FA-2A4D-4753-A927-47B5F0F98293
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIICfzCCAnsw
ggHkoAMCAQICCqanDr1kz71qujMwDQYJKoZIhvcNAQEFBQAwbjEZMBcGA1UEAxMQRmVsaXBlIFJv
ZHJpZ3VlejETMBEGA1UEChMKRkJBUiBmaWxlcjENMAsGA1UECxMERkJBUjEgMB4GCSqGSIb3DQEJ
ARYRZmFyQGlsbHVtZW5vcy5jb20xCzAJBgNVBAYTAlVTMB4XDTE0MDIyMjIxMDcyNFoXDTE5MDIy
MjIxMDcyNFowbjEZMBcGA1UEAxMQRmVsaXBlIFJvZHJpZ3VlejETMBEGA1UEChMKRkJBUiBmaWxl
cjENMAsGA1UECxMERkJBUjEgMB4GCSqGSIb3DQEJARYRZmFyQGlsbHVtZW5vcy5jb20xCzAJBgNV
BAYTAlVTMIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDgPLXDCrdOkVKK2699h0EDXjw1+eRJ
Q8q7sMKF8DgriyscXRCCDMwn+FlE32VZFMwBorYHxG7Y5rHV92Rw1Vo5/miyOm9yBC0SJ0AZL5CL
sl10walw2x14YtLJx23QyMLrjIfN5SNYYNMer53Cx5G5bsfhXtxT4RTDH0TfgoEQAQIDAQABoyAw
HjAPBgkqhkiG9y8BAQoEAgUAMAsGA1UdDwQEAwIDmDANBgkqhkiG9w0BAQUFAAOBgQA2J7u2FSZr
jgKJk8moqKjQHW8OiD0lR5nSCAK1KPWiHX2Lqp4Rf7tBGnHXkW6PqC2bNcSJelmJnl3cHHb65A8x
GWBx1euk1GPiX1wWYXufnMzVdE+yIb1CB+spbEZEFivwqwacxC3wh7CRC3Ar8EHO6f2SMKNzzGFI
RlRdlDzpcjGCAYEwggF9AgEBMHwwbjEZMBcGA1UEAxMQRmVsaXBlIFJvZHJpZ3VlejETMBEGA1UE
ChMKRkJBUiBmaWxlcjENMAsGA1UECxMERkJBUjEgMB4GCSqGSIb3DQEJARYRZmFyQGlsbHVtZW5v
cy5jb20xCzAJBgNVBAYTAlVTAgqmpw69ZM+9arozMAkGBSsOAwIaBQCgXTAYBgkqhkiG9w0BCQMx
CwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0xNzA2MjQxOTA4NDZaMCMGCSqGSIb3DQEJBDEW
BBQo+CSioj5x/3UFoph5rj+b9eWZnDANBgkqhkiG9w0BAQEFAASBgBd3D42RIvUP+UBgshhC9Zp2
dcS6wbRWCnOEhHjoSoj8rojzqpZ8LCG/M2rCqrxbnAXv75zfVfQZg7GjKlBfJ1TIYlwfsrjDzaPF
RIIyr2DuuqYJwfe0eHB0wL/3p4S30dJ+ROYVNEgA0SF8ZCmuam+BNKR0J7Mt8DXNK7oQT2HaAAAA
AAAA

--Apple-Mail=_9EB954FA-2A4D-4753-A927-47B5F0F98293--

