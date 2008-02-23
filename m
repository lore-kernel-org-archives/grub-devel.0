Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JT1oE-0008H8-OC
	for mharc-grub-devel@gnu.org; Sat, 23 Feb 2008 16:21:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JT1oC-0008Em-IG
	for grub-devel@gnu.org; Sat, 23 Feb 2008 16:21:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JT1oA-0008EM-A6
	for grub-devel@gnu.org; Sat, 23 Feb 2008 16:21:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JT1oA-0008EJ-52
	for grub-devel@gnu.org; Sat, 23 Feb 2008 16:21:22 -0500
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1JT1o9-0003vG-MM
	for grub-devel@gnu.org; Sat, 23 Feb 2008 16:21:21 -0500
Received: (qmail 31904 invoked from network); 23 Feb 2008 21:54:37 +0100
Received: from m2819p018.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.0.82) by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	23 Feb 2008 21:54:37 +0100
Mime-Version: 1.0 (Apple Message framework v753)
To: The GRUB 2 development of <grub-devel@gnu.org>
Message-Id: <CA499705-8705-4B82-BE03-871258EE6442@it-loops.com>
Content-Type: multipart/signed; micalg=sha1; boundary=Apple-Mail-3-7092684;
	protocol="application/pkcs7-signature"
From: Michael Guntsche <mike@it-loops.com>
Date: Sat, 23 Feb 2008 21:54:35 +0100
X-Mailer: Apple Mail (2.753)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
X-Greylist: delayed 1601 seconds by postgrey-1.27 at monty-python;
	Sat, 23 Feb 2008 16:21:20 EST
Subject: [PATCH] Fix prefix problem with LVM on RAID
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
X-List-Received-Date: Sat, 23 Feb 2008 21:21:24 -0000


--Apple-Mail-3-7092684
Content-Type: multipart/mixed;
	boundary=Apple-Mail-2-7092554


--Apple-Mail-2-7092554
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

Hello,

While testing a soon to be deployed setup here I noticed that grub- 
setup is setting the prefix wrong if you run
LVM on Software RAID

grub-setup -v /dev/md0
...
grub-setup: info: dos partition is -2, bsd partition is -2, prefix is  
(md0)(fatoftheland-main)/boot/grub
...

As you can see the there is also (md0) in the prefix which does not  
work.
Attached a small patch that fixes this problem for me. I am not sure  
if it is the best way to fix it so please take a look.
If the root device is on LVM only add the LVM part if it is on RAID  
only add the RAID part.

Kind regards,
Michael



--Apple-Mail-2-7092554
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name=lvm-on-raid.patch
Content-Disposition: attachment;
	filename=lvm-on-raid.patch

Index: util/i386/pc/grub-setup.c
===================================================================
RCS file: /sources/grub/grub2/util/i386/pc/grub-setup.c,v
retrieving revision 1.34
diff -u -r1.34 grub-setup.c
--- util/i386/pc/grub-setup.c	19 Feb 2008 14:00:11 -0000	1.34
+++ util/i386/pc/grub-setup.c	23 Feb 2008 19:10:34 -0000
@@ -610,6 +610,7 @@
   char *prefix;
   char *dest_dev;
   int must_embed = 0;
+  int is_lvm = 0;
   
   progname = "grub-setup";
 
@@ -742,6 +743,7 @@
     {
       char *newprefix;
       must_embed = 1;
+      is_lvm = 1;
 
       newprefix = xmalloc (1 + strlen (root_dev) + 1 + strlen (prefix) + 1);
       sprintf (newprefix, "(%s)%s", root_dev, prefix);
@@ -764,7 +766,7 @@
 
       for (i = 0; devicelist[i]; i++)
 	{
-	  setup (raid_prefix,
+	  setup (is_lvm ? prefix : raid_prefix,
 		 dir ? : DEFAULT_DIRECTORY,
 		 boot_file ? : DEFAULT_BOOT_FILE,
 		 core_file ? : DEFAULT_CORE_FILE,

--Apple-Mail-2-7092554--

--Apple-Mail-3-7092684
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
AW8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMDgwMjIzMjA1NDM2
WjAjBgkqhkiG9w0BCQQxFgQUodFF2/Eqe1v4k0zeH/L2m23bXPkwgYUGCSsGAQQBgjcQBDF4MHYw
YjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAq
BgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBAhAXeGafW9tpYlIyv1f3
vGU1MIGHBgsqhkiG9w0BCRACCzF4oHYwYjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBD
b25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJ
c3N1aW5nIENBAhAXeGafW9tpYlIyv1f3vGU1MA0GCSqGSIb3DQEBAQUABIIBAAka5Nq69VbBd6ov
leCMX2XFFBHquQG7GnJLRmC+pFMgKHuBN4oFjNhDjYlVzAmZIsu+SWVOpnV5KNiorPDjuoo5/hQy
glHiKcit/QV8tGFmGMIwA6qOG0w3YrNEcApQ7nrk1X0NTp3oBe0Dc4WRLSL9qIVTsMUQVyWgiGd4
rM3iZK/Rjw6VA9QggaXiKDfP77KVzNOoMkCsR3/wQ4JXMQuZ22te/NWnTPkbgKqGZ4jYgZJB+8xw
Mxv3BgsRiwJj/iJSbNVOqVjjzDGL6v5C4MXXgHkf5JyB9RuYdy3shse7McCNireD8aL3lLLHm9L5
C+S/a+B8UkFjbnwxiRdXlCEAAAAAAAA=

--Apple-Mail-3-7092684--


