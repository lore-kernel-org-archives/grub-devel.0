Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTJr4-0002yK-FE
	for mharc-grub-devel@gnu.org; Sun, 24 Feb 2008 11:37:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTJr3-0002xZ-0i
	for grub-devel@gnu.org; Sun, 24 Feb 2008 11:37:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTJr1-0002wz-8t
	for grub-devel@gnu.org; Sun, 24 Feb 2008 11:37:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTJr1-0002wv-3d
	for grub-devel@gnu.org; Sun, 24 Feb 2008 11:37:31 -0500
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1JTJr0-0007QL-Ij
	for grub-devel@gnu.org; Sun, 24 Feb 2008 11:37:30 -0500
Received: (qmail 11205 invoked from network); 24 Feb 2008 17:37:28 +0100
Received: from m2833p018.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.2.18) by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	24 Feb 2008 17:37:28 +0100
Mime-Version: 1.0 (Apple Message framework v753)
In-Reply-To: <CA499705-8705-4B82-BE03-871258EE6442@it-loops.com>
References: <CA499705-8705-4B82-BE03-871258EE6442@it-loops.com>
Content-Type: multipart/signed; micalg=sha1; boundary=Apple-Mail-1-78065190;
	protocol="application/pkcs7-signature"
Message-Id: <13CECE94-3931-4781-936E-02D401261D4A@it-loops.com>
From: Michael Guntsche <mike@it-loops.com>
Date: Sun, 24 Feb 2008 17:37:27 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.753)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: [PATCH] Fix prefix problem with LVM on RAID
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
X-List-Received-Date: Sun, 24 Feb 2008 16:37:33 -0000


--Apple-Mail-1-78065190
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed


On Feb 23, 2008, at 21:54, Michael Guntsche wrote:

> Hello,
>
> While testing a soon to be deployed setup here I noticed that grub- 
> setup is setting the prefix wrong if you run
> LVM on Software RAID
>
> grub-setup -v /dev/md0
> ...
> grub-setup: info: dos partition is -2, bsd partition is -2, prefix  
> is (md0)(fatoftheland-main)/boot/grub
> ...
>

Some more information regarding the patch I submitted.

What is happening exactly.

grub-setup first checks if we are on a LVM, we are so it is ok to  
prepend the (vg-lv). The next step is to check if we are on RAID.  
Unfortunately we are on RAID too and (md0) gets prepended as well. In  
the end we end up with a prefix that looks like

(md0)(vg-lv)/boot/grub

which obviously won't work.
grub-setup calls "setup" on every disk that is part of the Raid. All  
the patch does is to pass "prefix" instead of "raid_prefix" if we are  
on LVM. Raid_prefix is only used for this setup call and freed later  
on, so I did not bother to if that out as well.

I can really test this setup next week, when the final hardware  
arrives (hopefully) but grub-emu is already doing the right thing and  
for grub it will be still a boot off a LVM device which already works.

Kind regards,
Michael



--Apple-Mail-1-78065190
Content-Transfer-Encoding: base64
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Disposition: attachment;
	filename=smime.p7s

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIGIzCCAtww
ggJFoAMCAQICEBd4Zp9b22liUjK/V/e8ZTUwDQYJKoZIhvcNAQEFBQAwYjELMAkGA1UEBhMCWkEx
JTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQ
ZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBMB4XDTA3MTAzMTE2MDMwMVoXDTA4MTAzMDE2MDMw
MVowQzEfMB0GA1UEAxMWVGhhd3RlIEZyZWVtYWlsIE1lbWJlcjEgMB4GCSqGSIb3DQEJARYRbWlr
ZUBpdC1sb29wcy5jb20wggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC/D9ePLG2ZNk/Z
NXTRfUq7Rs+3k5M/nqmZ8riQYRnt8sCTj6o/fPS4qjaDf9jRfgbxViROiShFWMoBNJkKg91doJFk
FYdive8ujFfKpPR6FVGu8rN/sHUZM/gowZUcqDyIMAJVr7iiWhQYxP3U4hmprJsmUaGkjBU37Bcw
vJnEZ4gDCgYiZLiHUACDDfsl2xl5r6XvtXV9TsjWA3eQSeju68nQFP0PjFU+UtYfr3z1nFMJpuzE
xStjCEZ+EkYBOHK+RmBaOLEfF2Rq8175oaX5ScotY61s7wjADYesS//bvdcZ11jf/R+UCE90p8iC
Y1TjqqRv+zMc+VpyfG1dt9ELAgMBAAGjLjAsMBwGA1UdEQQVMBOBEW1pa2VAaXQtbG9vcHMuY29t
MAwGA1UdEwEB/wQCMAAwDQYJKoZIhvcNAQEFBQADgYEAgVh3S3v4j1ydxqgc/DWXcO5RRnyfLTjU
bJwYwTdaQVuykeXrT+2ITDIpOpVEqZ7xV/N9aKMM/izyQ8oMvw/J13TUm1N77kNCp5jYy1S+Ntuz
bCdOdFVA5tFVn/nMfmK1Is6NjK+0GmryYPEpn8vaP9ZGy57wCpKZrwmytgm3oPQwggM/MIICqKAD
AgECAgENMA0GCSqGSIb3DQEBBQUAMIHRMQswCQYDVQQGEwJaQTEVMBMGA1UECBMMV2VzdGVybiBD
YXBlMRIwEAYDVQQHEwlDYXBlIFRvd24xGjAYBgNVBAoTEVRoYXd0ZSBDb25zdWx0aW5nMSgwJgYD
VQQLEx9DZXJ0aWZpY2F0aW9uIFNlcnZpY2VzIERpdmlzaW9uMSQwIgYDVQQDExtUaGF3dGUgUGVy
c29uYWwgRnJlZW1haWwgQ0ExKzApBgkqhkiG9w0BCQEWHHBlcnNvbmFsLWZyZWVtYWlsQHRoYXd0
ZS5jb20wHhcNMDMwNzE3MDAwMDAwWhcNMTMwNzE2MjM1OTU5WjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0EwgZ8wDQYJKoZIhvcNAQEBBQADgY0AMIGJAoGBAMSmPFVz
VftOucqZWh5owHUEcJ3f6f+jHuy9zfVb8hp2vX8MOmHyv1HOAdTlUAow1wJjWiyJFXCO3cnwK4Va
qj9xVsuvPAsH5/EfkTYkKhPPK9Xzgnc9A74r/rsYPge/QIACZNenprufZdHFKlSFD0gEf6e20Txh
BEAeZBlyYLf7AgMBAAGjgZQwgZEwEgYDVR0TAQH/BAgwBgEB/wIBADBDBgNVHR8EPDA6MDigNqA0
hjJodHRwOi8vY3JsLnRoYXd0ZS5jb20vVGhhd3RlUGVyc29uYWxGcmVlbWFpbENBLmNybDALBgNV
HQ8EBAMCAQYwKQYDVR0RBCIwIKQeMBwxGjAYBgNVBAMTEVByaXZhdGVMYWJlbDItMTM4MA0GCSqG
SIb3DQEBBQUAA4GBAEiM0VCD6gsuzA2jZqxnD3+vrL7CF6FDlpSdf0whuPg2H6otnzYvwPQcUCCT
cDz9reFhYsPZOhl+hLGZGwDFGguCdJ4lUJRix9sncVcljd2pnDmOjCBPZV+V2vf3h9bGCE6u9uo0
5RAaWzVNd+NWIXiC3CEZNd4ksdMdRv9dX2VPMYIDEDCCAwwCAQEwdjBiMQswCQYDVQQGEwJaQTEl
MCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBl
cnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEBd4Zp9b22liUjK/V/e8ZTUwCQYFKw4DAhoFAKCC
AW8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMDgwMjI0MTYzNzI4
WjAjBgkqhkiG9w0BCQQxFgQUdSFPmLC5R/KkAd0tCRxyiP0679IwgYUGCSsGAQQBgjcQBDF4MHYw
YjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAq
BgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBAhAXeGafW9tpYlIyv1f3
vGU1MIGHBgsqhkiG9w0BCRACCzF4oHYwYjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBD
b25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJ
c3N1aW5nIENBAhAXeGafW9tpYlIyv1f3vGU1MA0GCSqGSIb3DQEBAQUABIIBABPotCsEfIzO5SjH
nmVEfkDsZkA2ky6yVuiSmZuUvgu8RQOu9p/4gG1X4tn5wx4u42jJzDaoAoowRVCQcuFGZKoLW1mj
lcrDe5gRRWRNa82wpdu3uKWVKhT/kzimtKF13315SPKbLR/kdj48mtSjMwN7vUXgyt9hx0R6wvHK
sr/mmrIL2b0cGwQQtLsZFMy3j2G5lbaOZ4OHDIC7A6dgLJ/NAf4VWw4enOHMGOvVIbQVl5wBaH8Q
Ax4v26pAQi8/bSn2d7hl0ZwQ7qzI7sNw7Dwfu+wJvK9bNA1Zb2H6TOHwtfBjlIXD0p217qLWRqDM
TqPlmQghrVz1QprUmdULg6kAAAAAAAA=

--Apple-Mail-1-78065190--


