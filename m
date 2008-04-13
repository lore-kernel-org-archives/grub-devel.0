Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jl4js-0005Z1-Qp
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 12:07:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jl4jr-0005YY-J7
	for grub-devel@gnu.org; Sun, 13 Apr 2008 12:07:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jl4jp-0005Xi-VL
	for grub-devel@gnu.org; Sun, 13 Apr 2008 12:07:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jl4jp-0005Xc-P5
	for grub-devel@gnu.org; Sun, 13 Apr 2008 12:07:29 -0400
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1Jl4jo-0000Ep-Pd
	for grub-devel@gnu.org; Sun, 13 Apr 2008 12:07:29 -0400
Received: (qmail 6848 invoked from network); 13 Apr 2008 18:07:23 +0200
Received: from 88-117-13-230.adsl.highway.telekom.at (HELO
	trillian.comsick.at) (88.117.13.230)
	by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	13 Apr 2008 18:07:23 +0200
Message-Id: <AF5DFCD5-7182-449B-8A76-2A1BEF23B851@it-loops.com>
From: Guntsche Michael <mike@it-loops.com>
To: Robert Millan <rmh@aybabtu.com>
In-Reply-To: <20080413150426.GB25883@thorin>
Content-Type: multipart/signed; boundary=Apple-Mail-1-14891890; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v919.2)
Date: Sun, 13 Apr 2008 18:07:22 +0200
References: <CA499705-8705-4B82-BE03-871258EE6442@it-loops.com>
	<20080413150426.GB25883@thorin>
X-Mailer: Apple Mail (2.919.2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 13 Apr 2008 16:07:31 -0000


--Apple-Mail-1-14891890
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit


On Apr 13, 2008, at 17:04, Robert Millan wrote:
> On Sat, Feb 23, 2008 at 09:54:35PM +0100, Michael Guntsche wrote:
>> Hello,
>>
>> While testing a soon to be deployed setup here I noticed that grub-
>> setup is setting the prefix wrong if you run
>> LVM on Software RAID
>>
>> grub-setup -v /dev/md0
>> ...
>> grub-setup: info: dos partition is -2, bsd partition is -2, prefix is
>> (md0)(fatoftheland-main)/boot/grub
>> ...
>>
>> As you can see the there is also (md0) in the prefix which does not
>> work.
>> Attached a small patch that fixes this problem for me. I am not sure
>> if it is the best way to fix it so please take a look.
>> If the root device is on LVM only add the LVM part if it is on RAID
>> only add the RAID part.
>
> Sorry for the delay in repliing.  I think it's more correct this  
> way.  Does
> it work for you?

Hello Robert,

Take a look at the for loop later on in the MD case, that is not being  
called with your patch.
The code gets all RAID disks and calls setup on each of them. I do not  
think the setup call further down is doing the same thing, haven't  
checked it though. With my patch "setup" is still called for each RAID  
member with the correct prefix. In the case of a faulty disk you can  
still boot from the degraded array, by choosing a different disk.

Kind regards,
Michael
--Apple-Mail-1-14891890
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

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
AW8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMDgwNDEzMTYwNzIy
WjAjBgkqhkiG9w0BCQQxFgQUq6hTibbqtlHRbCffz6pP7RSTYocwgYUGCSsGAQQBgjcQBDF4MHYw
YjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAq
BgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBAhAXeGafW9tpYlIyv1f3
vGU1MIGHBgsqhkiG9w0BCRACCzF4oHYwYjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBD
b25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJ
c3N1aW5nIENBAhAXeGafW9tpYlIyv1f3vGU1MA0GCSqGSIb3DQEBAQUABIIBAKx31MlkBNAylDKs
xTz7T7CMoCf9vMUqSy4Cad4kfHHC9Z727yOR+vilSWZCmk0kE4c9UpRoMGP5OPQ9Ol+z+wsHcMTu
/GOQk2PK+n4O7PXq0S5MDxl9xd02kfN5XaBUPqG4xvcN0hi+hcHilHuGPto+QzdBM58dWOhfz9U1
rDhu65IyL9IMjSVlPelsUvq4c7WTVSezVzyDgyi7aJinOSUfDJPJfMJb2iQEBpw0+4V+fdjRFf6y
prx+8OhlHSc7V8nuxcsZyn8OzgjpMtF8I1/Ar+eIREOmnFxNZzf5/7BNPFZEW4El7+z894keTRsV
c+EDriZyrhSnux/90HYaUPIAAAAAAAA=

--Apple-Mail-1-14891890--


