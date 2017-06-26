Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dPNns-000848-P7
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2017 02:47:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47560)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <far@illumenos.com>) id 1dPNnq-000842-KY
	for grub-devel@gnu.org; Mon, 26 Jun 2017 02:47:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <far@illumenos.com>) id 1dPNnn-0002TF-Ij
	for grub-devel@gnu.org; Mon, 26 Jun 2017 02:47:18 -0400
Received: from mail.illumenos.com ([46.101.240.157]:50602)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <far@illumenos.com>) id 1dPNnn-0002SR-6W
	for grub-devel@gnu.org; Mon, 26 Jun 2017 02:47:15 -0400
Received: from [192.168.1.33] (217-162-97-158.dynamic.hispeed.ch
	[217.162.97.158]); 
	by mail.illumenos.com (OpenSMTPD) with ESMTPSA id a8e70767;
	TLS version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-SHA bits=256 verify=NO; 
	Mon, 26 Jun 2017 06:47:10 +0000 (UTC)
Content-Type: multipart/signed;
	boundary="Apple-Mail=_42C088CE-DF7B-44D8-BED9-1C0543DB610D";
	protocol="application/pkcs7-signature"; micalg=sha1
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.6\))
Subject: Re: Possible regression in e2fsprogs-1.43.4  [RESOLVED]
From: Felipe A Rodriguez <far@illumenos.com>
In-Reply-To: <20170626024019.hni2k6uwfb7sknaw@thunk.org>
Date: Mon, 26 Jun 2017 08:46:48 +0200
Cc: Christian Hesse <list@eworm.de>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	linux-ext4@vger.kernel.org
Message-Id: <53DF6A08-AA60-4A9C-BD29-46475DAB528A@illumenos.com>
References: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
	<20170623195318.cfs4ftpmy5nhcccy@thunk.org>
	<20170623232935.13fa4688@leda>
	<048DD704-9937-4E2F-9BBD-2430CB734E2D@illumenos.com>
	<F43FD2C9-608B-4D5E-A61A-749993688E61@illumenos.com>
	<20170626024019.hni2k6uwfb7sknaw@thunk.org>
To: Theodore Ts'o <tytso@mit.edu>
X-Mailer: Apple Mail (2.1878.6)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 46.101.240.157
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
X-List-Received-Date: Mon, 26 Jun 2017 06:47:19 -0000


--Apple-Mail=_42C088CE-DF7B-44D8-BED9-1C0543DB610D
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Jun 26, 2017, at 4:40 AM, Theodore Ts'o <tytso@mit.edu> wrote:

> On Sun, Jun 25, 2017 at 08:16:39PM +0200, Felipe A Rodriguez wrote:
>>=20
>> Sysllinux chain-loading is not a factor (GRUB 2.00 still fails to
>> boot w/o it).  GRUB 2.02 does resolve the issue.  The command line
>> for 2.02 required a =93-p=94 switch which 2.00 does not.  This =
probably
>> caused an uncaught and unnoticed failure during installation in my
>> previous testing.
>=20
> Again, Debian is using e2fsprogs 1.43.4 and uses ext4 as the default
> file system, and GRUB 2.02 as the default boot system.  No one has
> complained about failures in the instsall process, and I'm pretty sure
> the Debian installer team has done their usual great job in testing
> and QA.  So if there was an issue in the combination of ext4,
> e2fsprogs 1.43.4 and Grub 2.02 in Debian Stretch (the latest Debian
> Stable, version 8.0) they would have found it.
>=20
> =85 snip

> So when you say that enabling the 64-bit file system feature causes a
> regression by causing Grub to fail to be able to read the root file
> system, I have to respectfully disagree.  I do it all the time when I
> reboot my kernel, and it Works For Me...
>=20
> 						- Ted

Huh ???  I indicated GRUB 2.00 stopped working with the upgrade to =
1.43.4, but GRUB 2.02 works fine.


Felipe=

--Apple-Mail=_42C088CE-DF7B-44D8-BED9-1C0543DB610D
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
CwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0xNzA2MjYwNjQ2NDlaMCMGCSqGSIb3DQEJBDEW
BBTx9AsQBa6kMFbOaH+9YH2e6G2cFTANBgkqhkiG9w0BAQEFAASBgN5rTCECKrAfmV8xkseKq3MG
ZSougu4a6q0gHSqm5WUUcsfDgVx149fPkT4LuW8BxHk9Kh/3WoeKZakSsqrSShf16PuxknTt37v7
af2RP1hdqSMqXlyIEFgQjetzQaY7p/VefRGijxxadMv7QcX6Q9l6hr5dJ4LOYSQmUeyGC4KeAAAA
AAAA

--Apple-Mail=_42C088CE-DF7B-44D8-BED9-1C0543DB610D--

